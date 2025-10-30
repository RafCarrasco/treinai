// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LogSet _$LogSetFromJson(Map<String, dynamic> json) => _LogSet(
  reps: (json['reps'] as num).toInt(),
  weightKg: (json['weightKg'] as num).toDouble(),
  restSec: (json['restSec'] as num).toInt(),
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$LogSetToJson(_LogSet instance) => <String, dynamic>{
  'reps': instance.reps,
  'weightKg': instance.weightKg,
  'restSec': instance.restSec,
  'timestamp': instance.timestamp?.toIso8601String(),
};

_LogEntry _$LogEntryFromJson(Map<String, dynamic> json) => _LogEntry(
  exerciseId: json['exerciseId'] as String,
  sets:
      (json['sets'] as List<dynamic>?)
          ?.map((e) => LogSet.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LogSet>[],
);

Map<String, dynamic> _$LogEntryToJson(_LogEntry instance) => <String, dynamic>{
  'exerciseId': instance.exerciseId,
  'sets': instance.sets,
};

_WorkoutLog _$WorkoutLogFromJson(Map<String, dynamic> json) => _WorkoutLog(
  id: json['id'] as String,
  athleteId: json['athleteId'] as String,
  workoutId: json['workoutId'] as String,
  startedAt: json['startedAt'] == null
      ? null
      : DateTime.parse(json['startedAt'] as String),
  completedAt: json['completedAt'] == null
      ? null
      : DateTime.parse(json['completedAt'] as String),
  entries:
      (json['entries'] as List<dynamic>?)
          ?.map((e) => LogEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LogEntry>[],
);

Map<String, dynamic> _$WorkoutLogToJson(_WorkoutLog instance) =>
    <String, dynamic>{
      'id': instance.id,
      'athleteId': instance.athleteId,
      'workoutId': instance.workoutId,
      'startedAt': instance.startedAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'entries': instance.entries,
    };
