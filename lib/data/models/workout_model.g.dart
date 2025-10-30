// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkoutItem _$WorkoutItemFromJson(Map<String, dynamic> json) => _WorkoutItem(
  exerciseId: json['exerciseId'] as String,
  order: (json['order'] as num).toInt(),
  setSchema:
      (json['setSchema'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const <int>[],
  restSecOverride: (json['restSecOverride'] as num?)?.toInt(),
  note: json['note'] as String?,
);

Map<String, dynamic> _$WorkoutItemToJson(_WorkoutItem instance) =>
    <String, dynamic>{
      'exerciseId': instance.exerciseId,
      'order': instance.order,
      'setSchema': instance.setSchema,
      'restSecOverride': instance.restSecOverride,
      'note': instance.note,
    };

_Workout _$WorkoutFromJson(Map<String, dynamic> json) => _Workout(
  id: json['id'] as String,
  title: json['title'] as String,
  letter: json['letter'] as String,
  createdByTrainerId: json['createdByTrainerId'] as String,
  exerciseItems:
      (json['exerciseItems'] as List<dynamic>?)
          ?.map((e) => WorkoutItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WorkoutItem>[],
);

Map<String, dynamic> _$WorkoutToJson(_Workout instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'letter': instance.letter,
  'createdByTrainerId': instance.createdByTrainerId,
  'exerciseItems': instance.exerciseItems,
};
