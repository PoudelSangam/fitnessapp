import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:developer' as developer;
import '../constants/api_constants.dart';
import '../constants/app_constants.dart';
import '../error/exceptions.dart';

class ApiClient {
  late final Dio _dio;
  final SharedPreferences _prefs;
  
  ApiClient(this._prefs) {
    _dio = Dio(BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      headers: {
        'Content-Type': ApiConstants.contentType,
      },
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ));
    
    _addInterceptors();
  }
  
  void _addInterceptors() {
    // Request interceptor to add authorization header
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        developer.log(
          '📤 API_CLIENT - Making request:',
          name: 'ApiClient',
        );
        developer.log(
          'Method: ${options.method}',
          name: 'ApiClient',
        );
        developer.log(
          'URL: ${options.uri}',
          name: 'ApiClient',
        );
        developer.log(
          'Headers: ${options.headers}',
          name: 'ApiClient',
        );
        developer.log(
          'Data: ${options.data}',
          name: 'ApiClient',
        );

        final token = _prefs.getString(AppConstants.accessToken);
        if (token != null) {
          options.headers[ApiConstants.authorization] = '${ApiConstants.bearer} $token';
          developer.log(
            '🔑 API_CLIENT - Added auth token: ${token.substring(0, 10)}...',
            name: 'ApiClient',
          );
        } else {
          developer.log(
            '⚠️ API_CLIENT - No auth token found',
            name: 'ApiClient',
          );
        }
        handler.next(options);
      },
      onResponse: (response, handler) {
        developer.log(
          '📥 API_CLIENT - Response received:',
          name: 'ApiClient',
        );
        developer.log(
          'Status: ${response.statusCode}',
          name: 'ApiClient',
        );
        developer.log(
          'Data: ${response.data}',
          name: 'ApiClient',
        );
        handler.next(response);
      },
      onError: (error, handler) async {
        developer.log(
          '❌ API_CLIENT - Request failed:',
          name: 'ApiClient',
        );
        developer.log(
          'Status: ${error.response?.statusCode}',
          name: 'ApiClient',
        );
        developer.log(
          'Message: ${error.message}',
          name: 'ApiClient',
        );
        developer.log(
          'Response: ${error.response?.data}',
          name: 'ApiClient',
        );

        // Handle token refresh on 401
        if (error.response?.statusCode == 401) {
          developer.log(
            '🔄 API_CLIENT - Attempting token refresh for 401 error',
            name: 'ApiClient',
          );
          try {
            await _refreshToken();
            
            // Retry the original request
            final options = error.requestOptions;
            final token = _prefs.getString(AppConstants.accessToken);
            if (token != null) {
              options.headers[ApiConstants.authorization] = '${ApiConstants.bearer} $token';
              developer.log(
                '✅ API_CLIENT - Token refreshed, retrying request',
                name: 'ApiClient',
              );
            }
            
            final response = await _dio.fetch(options);
            handler.resolve(response);
            return;
          } catch (e) {
            developer.log(
              '❌ API_CLIENT - Token refresh failed: $e',
              name: 'ApiClient',
              error: e,
            );
            // If refresh fails, clear tokens and let the error propagate
            await _clearTokens();
          }
        }
        
        handler.next(error);
      },
    ));
  }
  
  Future<void> _refreshToken() async {
    final refreshToken = _prefs.getString(AppConstants.refreshToken);
    if (refreshToken == null) {
      throw const AuthException('No refresh token available');
    }
    
    try {
      final response = await _dio.post(
        ApiConstants.refreshTokenEndpoint,
        data: {'refresh': refreshToken},
      );
      
      final newAccessToken = response.data['access'];
      await _prefs.setString(AppConstants.accessToken, newAccessToken);
    } catch (e) {
      throw const AuthException('Failed to refresh token');
    }
  }
  
  Future<void> _clearTokens() async {
    await _prefs.remove(AppConstants.accessToken);
    await _prefs.remove(AppConstants.refreshToken);
  }
  
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.get(path, queryParameters: queryParameters);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }
  
  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.post(path, data: data, queryParameters: queryParameters);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }
  
  Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.put(path, data: data, queryParameters: queryParameters);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }
  
  Future<Response> delete(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.delete(path, queryParameters: queryParameters);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }
  
  Exception _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkException('Connection timeout. Please check your internet connection.');
      case DioExceptionType.connectionError:
        return const NetworkException('No internet connection. Please check your network settings.');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        String message = 'Server error occurred';
        
        // Try to extract error message from response
        if (error.response?.data != null) {
          final data = error.response!.data;
          if (data is Map<String, dynamic>) {
            if (data.containsKey('message')) {
              message = data['message'];
            } else if (data.containsKey('detail')) {
              message = data['detail'];
            } else if (data.containsKey('error')) {
              message = data['error'];
            } else if (data.containsKey('non_field_errors')) {
              final errors = data['non_field_errors'];
              if (errors is List && errors.isNotEmpty) {
                message = errors.first.toString();
              }
            } else {
              // Handle field-specific errors
              final errorMessages = <String>[];
              data.forEach((key, value) {
                if (value is List && value.isNotEmpty) {
                  errorMessages.add('$key: ${value.first}');
                } else if (value is String) {
                  errorMessages.add('$key: $value');
                }
              });
              if (errorMessages.isNotEmpty) {
                message = errorMessages.join('\n');
              }
            }
          }
        }
        
        if (statusCode == 401) {
          return const AuthException('Invalid credentials. Please check your login details.');
        } else if (statusCode == 400) {
          return ValidationException(message);
        } else if (statusCode == 404) {
          return const ServerException('Service not found. Please contact support.');
        } else if (statusCode == 500) {
          return const ServerException('Internal server error. Please try again later.');
        } else {
          return ServerException(message, statusCode: statusCode);
        }
      case DioExceptionType.cancel:
        return const NetworkException('Request cancelled');
      case DioExceptionType.unknown:
        if (error.message?.contains('SocketException') == true) {
          return const NetworkException('Cannot connect to server. Please check if the backend is running.');
        }
        return NetworkException('Unknown network error: ${error.message ?? 'Unknown error'}');
      default:
        return const NetworkException('Network error occurred');
    }
  }
}
