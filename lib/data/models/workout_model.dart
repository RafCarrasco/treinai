import 'package:freezed_annotation/freezed_annotation.dart';
part 'workout_model.freezed.dart';
part 'workout_model.g.dart';

@freezed
abstract class WorkoutItem with _$WorkoutItem {
  const factory WorkoutItem({
    required String exerciseId,
    required int order,
    @Default(<int>[]) List<int> setSchema,
    int? restSecOverride,
    String? note,
  }) = _WorkoutItem;
  factory WorkoutItem.fromJson(Map<String, dynamic> json) => _$WorkoutItemFromJson(json);
}

@freezed
abstract class Workout with _$Workout {
  const factory Workout({
    required String id,
    required String title,
    required String letter,
    required String createdByTrainerId,
    @Default(<WorkoutItem>[]) List<WorkoutItem> exerciseItems,
  }) = _Workout;
  factory Workout.fromJson(Map<String, dynamic> json) => _$WorkoutFromJson(json);
}
