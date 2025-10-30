// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'max_record_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MaxRecord _$MaxRecordFromJson(Map<String, dynamic> json) => _MaxRecord(
  exerciseId: json['exerciseId'] as String,
  exerciseName: json['exerciseName'] as String,
  maxWeightKg: (json['maxWeightKg'] as num).toDouble(),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$MaxRecordToJson(_MaxRecord instance) =>
    <String, dynamic>{
      'exerciseId': instance.exerciseId,
      'exerciseName': instance.exerciseName,
      'maxWeightKg': instance.maxWeightKg,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
