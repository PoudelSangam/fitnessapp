import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/wellness_plan.dart';

abstract class WellnessRepository {
  Future<Either<Failure, WellnessPlan>> fetchUserPlan();
  Future<Either<Failure, void>> logActivity(int activityId, DateTime completedAt);
  Future<Either<Failure, JournalEntry>> createJournalEntry({
    required String content,
    required int moodRating,
    required int stressLevel,
    required int energyLevel,
    required List<String> tags,
  });
  Future<Either<Failure, List<JournalEntry>>> getJournalEntries({
    DateTime? startDate,
    DateTime? endDate,
  });
  Future<Either<Failure, Progress>> getProgress({
    DateTime? startDate,
    DateTime? endDate,
  });
  Future<Either<Failure, List<Activity>>> getRecommendedActivities();
}
