import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/user.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final int id;
  final String email;
  final String username;
  final int age;
  final String gender;
  final double height;
  final double weight;
  @JsonKey(name: 'self_reported_stress')
  final int selfReportedStress;
  @JsonKey(name: 'gad7_score')
  final int gad7Score;
  @JsonKey(name: 'physical_activity_week')
  final int physicalActivityWeek;
  @JsonKey(name: 'importance_stress_reduction')
  final int importanceStressReduction;
  @JsonKey(name: 'primary_goal')
  final int primaryGoal;
  @JsonKey(name: 'workout_goal_days')
  final int workoutGoalDays;
  @JsonKey(name: 'access')
  final String? accessToken;
  @JsonKey(name: 'refresh')
  final String? refreshToken;

  const UserModel({
    required this.id,
    required this.email,
    required this.username,
    required this.age,
    required this.gender,
    required this.height,
    required this.weight,
    required this.selfReportedStress,
    required this.gad7Score,
    required this.physicalActivityWeek,
    required this.importanceStressReduction,
    required this.primaryGoal,
    required this.workoutGoalDays,
    this.accessToken,
    this.refreshToken,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  User toEntity() {
    return User(
      id: id,
      email: email,
      username: username,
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
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      email: user.email,
      username: user.username,
      age: user.age,
      gender: user.gender,
      height: user.height,
      weight: user.weight,
      selfReportedStress: user.selfReportedStress,
      gad7Score: user.gad7Score,
      physicalActivityWeek: user.physicalActivityWeek,
      importanceStressReduction: user.importanceStressReduction,
      primaryGoal: user.primaryGoal,
      workoutGoalDays: user.workoutGoalDays,
      accessToken: user.accessToken,
      refreshToken: user.refreshToken,
    );
  }
}

@JsonSerializable()
class SignupRequest {
  final String email;
  final String username;
  final String password;
  final String password2;
  final int age;
  final String gender;
  final double height;
  final double weight;
  @JsonKey(name: 'self_reported_stress')
  final int selfReportedStress;
  @JsonKey(name: 'gad7_score')
  final int gad7Score;
  @JsonKey(name: 'physical_activity_week')
  final int physicalActivityWeek;
  @JsonKey(name: 'importance_stress_reduction')
  final int importanceStressReduction;
  @JsonKey(name: 'primary_goal')
  final int primaryGoal;
  @JsonKey(name: 'workout_goal_days')
  final int workoutGoalDays;

  const SignupRequest({
    required this.email,
    required this.username,
    required this.password,
    required this.password2,
    required this.age,
    required this.gender,
    required this.height,
    required this.weight,
    required this.selfReportedStress,
    required this.gad7Score,
    required this.physicalActivityWeek,
    required this.importanceStressReduction,
    required this.primaryGoal,
    required this.workoutGoalDays,
  });

  factory SignupRequest.fromJson(Map<String, dynamic> json) => _$SignupRequestFromJson(json);
  
  Map<String, dynamic> toJson() => _$SignupRequestToJson(this);
}

@JsonSerializable()
class LoginRequest {
  final String username;
  final String password;

  const LoginRequest({
    required this.username,
    required this.password,
  });

  factory LoginRequest.fromJson(Map<String, dynamic> json) => _$LoginRequestFromJson(json);
  
  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

@JsonSerializable()
class TokenResponse {
  @JsonKey(name: 'access')
  final String accessToken;
  @JsonKey(name: 'refresh')
  final String refreshToken;

  const TokenResponse({
    required this.accessToken,
    required this.refreshToken,
  });

  factory TokenResponse.fromJson(Map<String, dynamic> json) => _$TokenResponseFromJson(json);
  
  Map<String, dynamic> toJson() => _$TokenResponseToJson(this);
}
