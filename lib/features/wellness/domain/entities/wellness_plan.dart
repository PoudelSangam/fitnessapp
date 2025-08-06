import 'package:equatable/equatable.dart';

class WellnessPlan extends Equatable {
  final int id;
  final String title;
  final String description;
  final List<Activity> activities;
  final String category;
  final int duration; // in minutes
  final String difficulty;
  final DateTime createdAt;
  final DateTime updatedAt;

  const WellnessPlan({
    required this.id,
    required this.title,
    required this.description,
    required this.activities,
    required this.category,
    required this.duration,
    required this.difficulty,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        activities,
        category,
        duration,
        difficulty,
        createdAt,
        updatedAt,
      ];
}

class Activity extends Equatable {
  final int id;
  final String name;
  final String description;
  final String type; // workout, mindfulness, nutrition, etc.
  final int duration; // in minutes
  final String instructions;
  final List<String> equipment;
  final String difficulty;

  const Activity({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.duration,
    required this.instructions,
    required this.equipment,
    required this.difficulty,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        type,
        duration,
        instructions,
        equipment,
        difficulty,
      ];
}

class JournalEntry extends Equatable {
  final int id;
  final DateTime date;
  final String content;
  final int moodRating; // 1-10 scale
  final int stressLevel; // 1-10 scale
  final int energyLevel; // 1-10 scale
  final List<String> tags;

  const JournalEntry({
    required this.id,
    required this.date,
    required this.content,
    required this.moodRating,
    required this.stressLevel,
    required this.energyLevel,
    required this.tags,
  });

  @override
  List<Object?> get props => [
        id,
        date,
        content,
        moodRating,
        stressLevel,
        energyLevel,
        tags,
      ];
}

class Progress extends Equatable {
  final DateTime date;
  final int activitiesCompleted;
  final int totalActivities;
  final int streakDays;
  final double averageMood;
  final double averageStress;
  final double averageEnergy;
  final Map<String, int> categoryStats; // category -> completed count

  const Progress({
    required this.date,
    required this.activitiesCompleted,
    required this.totalActivities,
    required this.streakDays,
    required this.averageMood,
    required this.averageStress,
    required this.averageEnergy,
    required this.categoryStats,
  });

  @override
  List<Object?> get props => [
        date,
        activitiesCompleted,
        totalActivities,
        streakDays,
        averageMood,
        averageStress,
        averageEnergy,
        categoryStats,
      ];
}
