import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int id;
  final String email;
  final String username;
  final int age;
  final String gender;
  final double height;
  final double weight;
  final int selfReportedStress;
  final int gad7Score;
  final int physicalActivityWeek;
  final int importanceStressReduction;
  final int primaryGoal;
  final int workoutGoalDays;
  final String? accessToken;
  final String? refreshToken;

  const User({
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

  @override
  List<Object?> get props => [
        id,
        email,
        username,
        age,
        gender,
        height,
        weight,
        selfReportedStress,
        gad7Score,
        physicalActivityWeek,
        importanceStressReduction,
        primaryGoal,
        workoutGoalDays,
        accessToken,
        refreshToken,
      ];

  User copyWith({
    int? id,
    String? email,
    String? username,
    int? age,
    String? gender,
    double? height,
    double? weight,
    int? selfReportedStress,
    int? gad7Score,
    int? physicalActivityWeek,
    int? importanceStressReduction,
    int? primaryGoal,
    int? workoutGoalDays,
    String? accessToken,
    String? refreshToken,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      username: username ?? this.username,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      selfReportedStress: selfReportedStress ?? this.selfReportedStress,
      gad7Score: gad7Score ?? this.gad7Score,
      physicalActivityWeek: physicalActivityWeek ?? this.physicalActivityWeek,
      importanceStressReduction: importanceStressReduction ?? this.importanceStressReduction,
      primaryGoal: primaryGoal ?? this.primaryGoal,
      workoutGoalDays: workoutGoalDays ?? this.workoutGoalDays,
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
    );
  }
}
