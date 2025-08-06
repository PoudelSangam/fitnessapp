// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
      id: (json['id'] as num).toInt(),
      email: json['email'] as String,
      username: json['username'] as String,
      age: (json['age'] as num).toInt(),
      gender: json['gender'] as String,
      height: (json['height'] as num).toDouble(),
      weight: (json['weight'] as num).toDouble(),
      selfReportedStress: (json['self_reported_stress'] as num).toInt(),
      gad7Score: (json['gad7_score'] as num).toInt(),
      physicalActivityWeek: (json['physical_activity_week'] as num).toInt(),
      importanceStressReduction:
          (json['importance_stress_reduction'] as num).toInt(),
      primaryGoal: (json['primary_goal'] as num).toInt(),
      workoutGoalDays: (json['workout_goal_days'] as num).toInt(),
      accessToken: json['access'] as String?,
      refreshToken: json['refresh'] as String?,
    );

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'username': instance.username,
      'age': instance.age,
      'gender': instance.gender,
      'height': instance.height,
      'weight': instance.weight,
      'self_reported_stress': instance.selfReportedStress,
      'gad7_score': instance.gad7Score,
      'physical_activity_week': instance.physicalActivityWeek,
      'importance_stress_reduction': instance.importanceStressReduction,
      'primary_goal': instance.primaryGoal,
      'workout_goal_days': instance.workoutGoalDays,
      'access': instance.accessToken,
      'refresh': instance.refreshToken,
    };

SignupRequest _$SignupRequestFromJson(Map<String, dynamic> json) =>
    SignupRequest(
      email: json['email'] as String,
      username: json['username'] as String,
      password: json['password'] as String,
      password2: json['password2'] as String,
      age: (json['age'] as num).toInt(),
      gender: json['gender'] as String,
      height: (json['height'] as num).toDouble(),
      weight: (json['weight'] as num).toDouble(),
      selfReportedStress: (json['self_reported_stress'] as num).toInt(),
      gad7Score: (json['gad7_score'] as num).toInt(),
      physicalActivityWeek: (json['physical_activity_week'] as num).toInt(),
      importanceStressReduction:
          (json['importance_stress_reduction'] as num).toInt(),
      primaryGoal: (json['primary_goal'] as num).toInt(),
      workoutGoalDays: (json['workout_goal_days'] as num).toInt(),
    );

Map<String, dynamic> _$SignupRequestToJson(SignupRequest instance) =>
    <String, dynamic>{
      'email': instance.email,
      'username': instance.username,
      'password': instance.password,
      'password2': instance.password2,
      'age': instance.age,
      'gender': instance.gender,
      'height': instance.height,
      'weight': instance.weight,
      'self_reported_stress': instance.selfReportedStress,
      'gad7_score': instance.gad7Score,
      'physical_activity_week': instance.physicalActivityWeek,
      'importance_stress_reduction': instance.importanceStressReduction,
      'primary_goal': instance.primaryGoal,
      'workout_goal_days': instance.workoutGoalDays,
    };

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) => LoginRequest(
      username: json['username'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$LoginRequestToJson(LoginRequest instance) =>
    <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
    };

TokenResponse _$TokenResponseFromJson(Map<String, dynamic> json) =>
    TokenResponse(
      accessToken: json['access'] as String,
      refreshToken: json['refresh'] as String,
    );

Map<String, dynamic> _$TokenResponseToJson(TokenResponse instance) =>
    <String, dynamic>{
      'access': instance.accessToken,
      'refresh': instance.refreshToken,
    };
