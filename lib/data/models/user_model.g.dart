// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUser _$AppUserFromJson(Map<String, dynamic> json) => _AppUser(
  uid: json['uid'] as String,
  email: json['email'] as String,
  displayName: json['displayName'] as String?,
  role: json['role'] as String? ?? 'athlete',
  photoUrl: json['photoUrl'] as String?,
  cpfMasked: json['cpfMasked'] as String?,
  cpfHash: json['cpfHash'] as String?,
  createdAt: const TimestampConverter().fromJson(json['createdAt']),
);

Map<String, dynamic> _$AppUserToJson(_AppUser instance) => <String, dynamic>{
  'uid': instance.uid,
  'email': instance.email,
  'displayName': instance.displayName,
  'role': instance.role,
  'photoUrl': instance.photoUrl,
  'cpfMasked': instance.cpfMasked,
  'cpfHash': instance.cpfHash,
  'createdAt': const TimestampConverter().toJson(instance.createdAt),
};
