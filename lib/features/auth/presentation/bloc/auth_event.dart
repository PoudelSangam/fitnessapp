part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class AuthSignupRequested extends AuthEvent {
  final String email;
  final String username;
  final String password;
  final String password2;
  final int? age;
  final String? gender;
  final double? height;
  final double? weight;
  final int selfReportedStress;
  final int gad7Score;
  final int physicalActivityWeek;
  final int importanceStressReduction;
  final int primaryGoal;
  final int workoutGoalDays;

  const AuthSignupRequested({
    required this.email,
    required this.username,
    required this.password,
    required this.password2,
    this.age,
    this.gender,
    this.height,
    this.weight,
    required this.selfReportedStress,
    required this.gad7Score,
    required this.physicalActivityWeek,
    required this.importanceStressReduction,
    required this.primaryGoal,
    required this.workoutGoalDays,
  });

  @override
  List<Object> get props => [
        email,
        username,
        password,
        password2,
        if (age != null) age!,
        if (gender != null) gender!,
        if (height != null) height!,
        if (weight != null) weight!,
        selfReportedStress,
        gad7Score,
        physicalActivityWeek,
        importanceStressReduction,
        primaryGoal,
        workoutGoalDays,
      ];
}

class AuthLoginRequested extends AuthEvent {
  final String username;
  final String password;

  const AuthLoginRequested({
    required this.username,
    required this.password,
  });

  @override
  List<Object> get props => [username, password];
}

class AuthLogoutRequested extends AuthEvent {}

class AuthCheckRequested extends AuthEvent {}

class AuthRefreshTokenRequested extends AuthEvent {}
