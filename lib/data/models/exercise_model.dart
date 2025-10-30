import 'package:freezed_annotation/freezed_annotation.dart';
part 'exercise_model.freezed.dart';
part 'exercise_model.g.dart';

@freezed
abstract class MediaFile with _$MediaFile {
  const factory MediaFile({required String type, required String url}) = _MediaFile;
  factory MediaFile.fromJson(Map<String, dynamic> json) => _$MediaFileFromJson(json);
}

@freezed
abstract class Exercise with _$Exercise {
  const factory Exercise({
    required String id,
    required String name,
    String? description,
    @Default(<MediaFile>[]) List<MediaFile> media,
    @Default(60) int defaultRestSec,
    required String createdBy,
  }) = _Exercise;

  factory Exercise.fromJson(Map<String, dynamic> json) => _$ExerciseFromJson(json);
}
