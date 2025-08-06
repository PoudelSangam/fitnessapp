import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:developer' as developer;
import '../../../core/error/failures.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/constants/app_constants.dart';
import '../domain/entities/user.dart';
import '../domain/repositories/auth_repository.dart';
import 'auth_remote_datasource.dart';
import 'models/user_model.dart';
import 'dart:convert';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SharedPreferences sharedPreferences;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.sharedPreferences,
  });

  @override
  Future<Either<Failure, User>> signup({
    required String email,
    required String username,
    required String password,
    required String password2,
    required int age,
    required String gender,
    required double height,
    required double weight,
    required int selfReportedStress,
    required int gad7Score,
    required int physicalActivityWeek,
    required int importanceStressReduction,
    required int primaryGoal,
    required int workoutGoalDays,
  }) async {
    try {
      developer.log(
        '📝 AUTH_REPOSITORY - Starting signup process',
        name: 'AuthRepository',
      );
      developer.log(
        '📋 AUTH_REPOSITORY - Signup parameters: email=$email, username=$username, age=$age, gender=$gender, height=$height, weight=$weight',
        name: 'AuthRepository',
      );

      final request = SignupRequest(
        email: email,
        username: username,
        password: password,
        password2: password2,
        age: age,
        gender: gender,
        height: height,
        weight: weight,
        selfReportedStress: selfReportedStress,
        gad7Score: gad7Score,
        physicalActivityWeek: physicalActivityWeek,
        importanceStressReduction: importanceStressReduction,
        primaryGoal: primaryGoal,
        workoutGoalDays: workoutGoalDays,
      );

      developer.log(
        '🔄 AUTH_REPOSITORY - Calling remote data source for signup',
        name: 'AuthRepository',
      );

      final userModel = await remoteDataSource.signup(request);
      
      developer.log(
        '✅ AUTH_REPOSITORY - Signup successful, converting to entity',
        name: 'AuthRepository',
      );
      
      final user = userModel.toEntity();
      
      developer.log(
        '💾 AUTH_REPOSITORY - Saving user locally',
        name: 'AuthRepository',
      );
      
      // Save user locally
      await saveUserLocally(user);
      
      developer.log(
        '🎉 AUTH_REPOSITORY - Signup process completed successfully',
        name: 'AuthRepository',
      );
      
      return Right(user);
    } on ServerException catch (e) {
      developer.log(
        '❌ AUTH_REPOSITORY - Server exception: ${e.message}',
        name: 'AuthRepository',
        error: e,
      );
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      developer.log(
        '❌ AUTH_REPOSITORY - Network exception: ${e.message}',
        name: 'AuthRepository',
        error: e,
      );
      return Left(NetworkFailure(e.message));
    } on ValidationException catch (e) {
      developer.log(
        '❌ AUTH_REPOSITORY - Validation exception: ${e.message}',
        name: 'AuthRepository',
        error: e,
      );
      return Left(ValidationFailure(e.message));
    } catch (e) {
      developer.log(
        '❌ AUTH_REPOSITORY - Unexpected exception: $e',
        name: 'AuthRepository',
        error: e,
      );
      return Left(ServerFailure('An unexpected error occurred: $e'));
    }
  }

  @override
  Future<Either<Failure, User>> login({
    required String username,
    required String password,
  }) async {
    try {
      developer.log(
        '🔐 AUTH_REPOSITORY - Login attempt for username: $username',
        name: 'AuthRepository',
      );

      final request = LoginRequest(
        username: username,
        password: password,
      );

      developer.log(
        '📤 AUTH_REPOSITORY - Calling remote data source login',
        name: 'AuthRepository',
      );

      final tokenResponse = await remoteDataSource.login(request);
      
      developer.log(
        '🔑 AUTH_REPOSITORY - Token received, saving to SharedPreferences',
        name: 'AuthRepository',
      );

      // Save tokens
      await sharedPreferences.setString(AppConstants.accessToken, tokenResponse.accessToken);
      await sharedPreferences.setString(AppConstants.refreshToken, tokenResponse.refreshToken);
      
      developer.log(
        '✅ AUTH_REPOSITORY - Login successful for user: $username',
        name: 'AuthRepository',
      );

      // Create user entity with tokens - you might want to fetch user profile separately
      final user = User(
        id: 0, // This should be fetched from a user profile endpoint
        email: '',
        username: username,
        age: 0,
        gender: '',
        height: 0,
        weight: 0,
        selfReportedStress: 0,
        gad7Score: 0,
        physicalActivityWeek: 0,
        importanceStressReduction: 0,
        primaryGoal: 0,
        workoutGoalDays: 0,
        accessToken: tokenResponse.accessToken,
        refreshToken: tokenResponse.refreshToken,
      );
      
      return Right(user);
    } on ServerException catch (e) {
      developer.log(
        '❌ AUTH_REPOSITORY - ServerException: ${e.message}',
        name: 'AuthRepository',
        error: e,
      );
      return Left(ServerFailure('Server error: ${e.message}'));
    } on NetworkException catch (e) {
      developer.log(
        '❌ AUTH_REPOSITORY - NetworkException: ${e.message}',
        name: 'AuthRepository',
        error: e,
      );
      return Left(NetworkFailure('Network error: ${e.message}'));
    } on ValidationException catch (e) {
      developer.log(
        '❌ AUTH_REPOSITORY - ValidationException: ${e.message}',
        name: 'AuthRepository',
        error: e,
      );
      return Left(ValidationFailure('Validation error: ${e.message}'));
    } catch (e) {
      developer.log(
        '🚨 AUTH_REPOSITORY - Unexpected error during login: $e',
        name: 'AuthRepository',
        error: e,
      );
      return Left(ServerFailure('Unexpected login error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, String>> refreshToken() async {
    try {
      final refreshTokenString = sharedPreferences.getString(AppConstants.refreshToken);
      if (refreshTokenString == null) {
        return const Left(AuthFailure('No refresh token available'));
      }

      final newAccessToken = await remoteDataSource.refreshToken(refreshTokenString);
      await sharedPreferences.setString(AppConstants.accessToken, newAccessToken);
      
      return Right(newAccessToken);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Failed to refresh token'));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await sharedPreferences.remove(AppConstants.accessToken);
      await sharedPreferences.remove(AppConstants.refreshToken);
      await sharedPreferences.remove(AppConstants.userProfile);
      
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to logout'));
    }
  }

  @override
  Future<Either<Failure, User?>> getCurrentUser() async {
    try {
      final userJson = sharedPreferences.getString(AppConstants.userProfile);
      if (userJson == null) return const Right(null);
      
      final userMap = json.decode(userJson);
      final userModel = UserModel.fromJson(userMap);
      
      return Right(userModel.toEntity());
    } catch (e) {
      return Left(CacheFailure('Failed to get current user'));
    }
  }

  @override
  Future<Either<Failure, void>> saveUserLocally(User user) async {
    try {
      final userModel = UserModel.fromEntity(user);
      final userJson = json.encode(userModel.toJson());
      await sharedPreferences.setString(AppConstants.userProfile, userJson);
      
      // Save tokens separately for easy access
      if (user.accessToken != null) {
        await sharedPreferences.setString(AppConstants.accessToken, user.accessToken!);
      }
      if (user.refreshToken != null) {
        await sharedPreferences.setString(AppConstants.refreshToken, user.refreshToken!);
      }
      
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to save user locally'));
    }
  }
}
