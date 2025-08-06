import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'dart:developer' as developer;
import '../../domain/entities/user.dart';
import '../../domain/usecases/signup_user.dart';
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/refresh_token.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignupUser _signupUser;
  final LoginUser _loginUser;
  final RefreshToken _refreshToken;

  AuthBloc({
    required SignupUser signupUser,
    required LoginUser loginUser,
    required RefreshToken refreshToken,
  })  : _signupUser = signupUser,
        _loginUser = loginUser,
        _refreshToken = refreshToken,
        super(AuthInitial()) {
    on<AuthSignupRequested>(_onSignupRequested);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
    on<AuthCheckRequested>(_onCheckRequested);
    on<AuthRefreshTokenRequested>(_onRefreshTokenRequested);
  }

  Future<void> _onSignupRequested(
    AuthSignupRequested event,
    Emitter<AuthState> emit,
  ) async {
    developer.log(
      '🚀 AUTH_BLOC - Signup requested',
      name: 'AuthBloc',
    );
    developer.log(
      '📧 AUTH_BLOC - Email: ${event.email}',
      name: 'AuthBloc',
    );
    developer.log(
      '👤 AUTH_BLOC - Username: ${event.username}',
      name: 'AuthBloc',
    );
    developer.log(
      '📊 AUTH_BLOC - Age: ${event.age}, Gender: ${event.gender}, Height: ${event.height}, Weight: ${event.weight}',
      name: 'AuthBloc',
    );

    emit(AuthLoading());

    final result = await _signupUser.call(
      email: event.email,
      username: event.username,
      password: event.password,
      password2: event.password2,
      age: event.age,
      gender: event.gender,
      height: event.height,
      weight: event.weight,
      selfReportedStress: event.selfReportedStress,
      gad7Score: event.gad7Score,
      physicalActivityWeek: event.physicalActivityWeek,
      importanceStressReduction: event.importanceStressReduction,
      primaryGoal: event.primaryGoal,
      workoutGoalDays: event.workoutGoalDays,
    );

    result.fold(
      (failure) {
        developer.log(
          '❌ AUTH_BLOC - Signup failed: ${failure.message}',
          name: 'AuthBloc',
        );
        developer.log(
          '🔍 AUTH_BLOC - Failure type: ${failure.runtimeType}',
          name: 'AuthBloc',
        );
        
        emit(AuthError(failure.message));
      },
      (user) {
        developer.log(
          '✅ AUTH_BLOC - Signup successful for user: ${event.username}',
          name: 'AuthBloc',
        );
        developer.log(
          '🆔 AUTH_BLOC - User ID: ${user.id}',
          name: 'AuthBloc',
        );
        developer.log(
          '🔑 AUTH_BLOC - Access token received: ${user.accessToken != null ? "${user.accessToken!.substring(0, 10)}..." : "null"}',
          name: 'AuthBloc',
        );
        
        emit(AuthAuthenticated(user));
      },
    );
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    developer.log(
      '🔐 AUTH_BLOC - Login requested for username: ${event.username}',
      name: 'AuthBloc',
    );

    emit(AuthLoading());

    final result = await _loginUser.call(
      username: event.username,
      password: event.password,
    );

    result.fold(
      (failure) {
        developer.log(
          '❌ AUTH_BLOC - Login failed: ${failure.message}',
          name: 'AuthBloc',
        );
        developer.log(
          '🔍 AUTH_BLOC - Failure type: ${failure.runtimeType}',
          name: 'AuthBloc',
        );
        
        // Create detailed error message for debugging
        String detailedError = 'Authentication Failed\n\n';
        detailedError += 'Error Type: ${failure.runtimeType}\n';
        detailedError += 'Error Message: ${failure.message}\n';
        detailedError += 'Username: ${event.username}\n';
        detailedError += 'Timestamp: ${DateTime.now()}\n';
        
        emit(AuthError(detailedError));
      },
      (user) {
        developer.log(
          '✅ AUTH_BLOC - Login successful for user: ${event.username}',
          name: 'AuthBloc',
        );
        developer.log(
          '🔑 AUTH_BLOC - Access token received: ${user.accessToken?.substring(0, 10)}...',
          name: 'AuthBloc',
        );
        
        emit(AuthAuthenticated(user));
      },
    );
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthUnauthenticated());
  }

  Future<void> _onCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    // Check if user is authenticated by checking stored tokens
    // This would typically call a use case to check current user
    emit(AuthUnauthenticated());
  }

  Future<void> _onRefreshTokenRequested(
    AuthRefreshTokenRequested event,
    Emitter<AuthState> emit,
  ) async {
    final result = await _refreshToken.call();

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (token) {
        // Token refreshed successfully
        // You might want to update the current user state here
      },
    );
  }
}
