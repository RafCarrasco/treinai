import 'package:freezed_annotation/freezed_annotation.dart';
part 'assignment_model.freezed.dart';
part 'assignment_model.g.dart';

@freezed
abstract class Assignment with _$Assignment {
  const factory Assignment({
    required String workoutId,
    required String trainerId,
  }) = _Assignment;

  factory Assignment.fromJson(Map<String, dynamic> json) =>
      _$AssignmentFromJson(json);
}
