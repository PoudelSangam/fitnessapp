import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user.dart';

abstract class AuthRepository {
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
  });
  
  Future<Either<Failure, User>> login({
    required String username,
    required String password,
  });
  
  Future<Either<Failure, String>> refreshToken();
  
  Future<Either<Failure, void>> logout();
  
  Future<Either<Failure, User?>> getCurrentUser();
  
  Future<Either<Failure, void>> saveUserLocally(User user);
}
