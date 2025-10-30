import 'package:freezed_annotation/freezed_annotation.dart';
part 'max_record_model.freezed.dart';
part 'max_record_model.g.dart';

@freezed
abstract class MaxRecord with _$MaxRecord {
  const factory MaxRecord({
    required String exerciseId,
    required String exerciseName,
    required double maxWeightKg,
    DateTime? updatedAt,
  }) = _MaxRecord;
  factory MaxRecord.fromJson(Map<String, dynamic> json) => _$MaxRecordFromJson(json);
}
