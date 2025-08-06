import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class SignupUser {
  final AuthRepository repository;

  SignupUser(this.repository);

  Future<Either<Failure, User>> call({
    required String email,
    required String username,
    required String password,
    required String password2,
    int? age,
    String? gender,
    double? height,
    double? weight,
    required int selfReportedStress,
    required int gad7Score,
    required int physicalActivityWeek,
    required int importanceStressReduction,
    required int primaryGoal,
    required int workoutGoalDays,
  }) async {
    return await repository.signup(
      email: email,
      username: username,
      password: password,
      password2: password2,
      age: age ?? 0,
      gender: gender ?? '',
      height: height ?? 0.0,
      weight: weight ?? 0.0,
      selfReportedStress: selfReportedStress,
      gad7Score: gad7Score,
      physicalActivityWeek: physicalActivityWeek,
      importanceStressReduction: importanceStressReduction,
      primaryGoal: primaryGoal,
      workoutGoalDays: workoutGoalDays,
    );
  }
}
