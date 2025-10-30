// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercise_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MediaFile _$MediaFileFromJson(Map<String, dynamic> json) =>
    _MediaFile(type: json['type'] as String, url: json['url'] as String);

Map<String, dynamic> _$MediaFileToJson(_MediaFile instance) =>
    <String, dynamic>{'type': instance.type, 'url': instance.url};

_Exercise _$ExerciseFromJson(Map<String, dynamic> json) => _Exercise(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  media:
      (json['media'] as List<dynamic>?)
          ?.map((e) => MediaFile.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MediaFile>[],
  defaultRestSec: (json['defaultRestSec'] as num?)?.toInt() ?? 60,
  createdBy: json['createdBy'] as String,
);

Map<String, dynamic> _$ExerciseToJson(_Exercise instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'media': instance.media,
  'defaultRestSec': instance.defaultRestSec,
  'createdBy': instance.createdBy,
};
