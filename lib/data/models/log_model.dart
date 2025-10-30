import 'package:freezed_annotation/freezed_annotation.dart';
part 'log_model.freezed.dart';
part 'log_model.g.dart';

@freezed
abstract class LogSet with _$LogSet {
  const factory LogSet({
    required int reps,
    required double weightKg,
    required int restSec,
    DateTime? timestamp,
  }) = _LogSet;
  factory LogSet.fromJson(Map<String, dynamic> json) => _$LogSetFromJson(json);
}

@freezed
abstract class LogEntry with _$LogEntry {
  const factory LogEntry({
    required String exerciseId,
    @Default(<LogSet>[]) List<LogSet> sets,
  }) = _LogEntry;
  factory LogEntry.fromJson(Map<String, dynamic> json) => _$LogEntryFromJson(json);
}

@freezed
abstract class WorkoutLog with _$WorkoutLog {
  const factory WorkoutLog({
    required String id,
    required String athleteId,
    required String workoutId,
    DateTime? startedAt,
    DateTime? completedAt,
    @Default(<LogEntry>[]) List<LogEntry> entries,
  }) = _WorkoutLog;
  factory WorkoutLog.fromJson(Map<String, dynamic> json) => _$WorkoutLogFromJson(json);
}
