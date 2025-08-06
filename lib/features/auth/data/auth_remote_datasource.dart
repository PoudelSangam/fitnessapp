import 'dart:developer' as developer;
import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/error/exceptions.dart';
import 'models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signup(SignupRequest request);
  Future<TokenResponse> login(LoginRequest request);
  Future<String> refreshToken(String refreshToken);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl(this.apiClient);

  @override
  Future<UserModel> signup(SignupRequest request) async {
    try {
      // Log the complete signup payload
      final signupPayload = request.toJson();
      developer.log(
        '🚀 SIGNUP PAYLOAD - Sending data to backend:',
        name: 'AuthRemoteDataSource',
      );
      developer.log(
        'URL: ${ApiConstants.baseUrl}${ApiConstants.signupEndpoint}',
        name: 'AuthRemoteDataSource',
      );
      developer.log(
        'Payload: ${signupPayload.toString()}',
        name: 'AuthRemoteDataSource',
      );

      final response = await apiClient.post(
        ApiConstants.signupEndpoint,
        data: signupPayload,
      );

      developer.log(
        '✅ SIGNUP SUCCESS - Response: ${response.statusCode}',
        name: 'AuthRemoteDataSource',
      );

      return UserModel.fromJson(response.data);
    } catch (e) {
      developer.log(
        '❌ SIGNUP ERROR - Exception: $e',
        name: 'AuthRemoteDataSource',
        error: e,
      );
      throw _handleException(e, 'signup');
    }
  }

  @override
  Future<TokenResponse> login(LoginRequest request) async {
    try {
      // Log the complete login payload and request details
      final loginPayload = request.toJson();
      final loginUrl = '${ApiConstants.baseUrl}${ApiConstants.loginEndpoint}';
      
      developer.log(
        '🔐 LOGIN PAYLOAD - Sending credentials to backend:',
        name: 'AuthRemoteDataSource',
      );
      developer.log(
        'URL: $loginUrl',
        name: 'AuthRemoteDataSource',
      );
      developer.log(
        'Payload: ${loginPayload.toString()}',
        name: 'AuthRemoteDataSource',
      );
      developer.log(
        'Username: ${request.username}',
        name: 'AuthRemoteDataSource',
      );
      developer.log(
        'Password: ${"*" * request.password.length} (${request.password.length} chars)',
        name: 'AuthRemoteDataSource',
      );

      final response = await apiClient.post(
        ApiConstants.loginEndpoint,
        data: loginPayload,
      );

      developer.log(
        '✅ LOGIN SUCCESS - Response: ${response.statusCode}',
        name: 'AuthRemoteDataSource',
      );
      developer.log(
        '📦 LOGIN RESPONSE - Data: ${response.data.toString()}',
        name: 'AuthRemoteDataSource',
      );

      return TokenResponse.fromJson(response.data);
    } catch (e) {
      developer.log(
        '❌ LOGIN ERROR - Exception occurred:',
        name: 'AuthRemoteDataSource',
      );
      developer.log(
        'Error Type: ${e.runtimeType}',
        name: 'AuthRemoteDataSource',
      );
      developer.log(
        'Error Message: $e',
        name: 'AuthRemoteDataSource',
        error: e,
      );
      
      throw _handleException(e, 'login');
    }
  }

  @override
  Future<String> refreshToken(String refreshToken) async {
    try {
      final refreshPayload = {'refresh': refreshToken};
      
      developer.log(
        '🔄 TOKEN REFRESH - Sending request:',
        name: 'AuthRemoteDataSource',
      );
      developer.log(
        'URL: ${ApiConstants.baseUrl}${ApiConstants.refreshTokenEndpoint}',
        name: 'AuthRemoteDataSource',
      );
      developer.log(
        'Payload: ${refreshPayload.toString()}',
        name: 'AuthRemoteDataSource',
      );

      final response = await apiClient.post(
        ApiConstants.refreshTokenEndpoint,
        data: refreshPayload,
      );

      developer.log(
        '✅ TOKEN REFRESH SUCCESS - Response: ${response.statusCode}',
        name: 'AuthRemoteDataSource',
      );

      return response.data['access'];
    } catch (e) {
      developer.log(
        '❌ TOKEN REFRESH ERROR - Exception: $e',
        name: 'AuthRemoteDataSource',
        error: e,
      );
      throw _handleException(e, 'token_refresh');
    }
  }

  /// Enhanced exception handling with detailed logging
  Exception _handleException(dynamic error, String operation) {
    developer.log(
      '🚨 EXCEPTION HANDLER - Operation: $operation',
      name: 'AuthRemoteDataSource',
    );
    developer.log(
      'Error Details: $error',
      name: 'AuthRemoteDataSource',
    );

    // Return detailed exception based on the error type
    if (error.toString().contains('401')) {
      return ServerException('Authentication failed - Invalid credentials (401)');
    } else if (error.toString().contains('400')) {
      return ValidationException('Invalid request data (400)');
    } else if (error.toString().contains('404')) {
      return ServerException('Authentication endpoint not found (404)');
    } else if (error.toString().contains('500')) {
      return ServerException('Internal server error (500)');
    } else if (error.toString().contains('network') || error.toString().contains('connection')) {
      return NetworkException('Network connection failed - Check your internet connection');
    } else {
      return ServerException('Authentication error: ${error.toString()}');
    }
  }
}
