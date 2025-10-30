// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'max_record_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaxRecord {

 String get exerciseId; String get exerciseName; double get maxWeightKg; DateTime? get updatedAt;
/// Create a copy of MaxRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaxRecordCopyWith<MaxRecord> get copyWith => _$MaxRecordCopyWithImpl<MaxRecord>(this as MaxRecord, _$identity);

  /// Serializes this MaxRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaxRecord&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&(identical(other.exerciseName, exerciseName) || other.exerciseName == exerciseName)&&(identical(other.maxWeightKg, maxWeightKg) || other.maxWeightKg == maxWeightKg)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,exerciseId,exerciseName,maxWeightKg,updatedAt);

@override
String toString() {
  return 'MaxRecord(exerciseId: $exerciseId, exerciseName: $exerciseName, maxWeightKg: $maxWeightKg, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $MaxRecordCopyWith<$Res>  {
  factory $MaxRecordCopyWith(MaxRecord value, $Res Function(MaxRecord) _then) = _$MaxRecordCopyWithImpl;
@useResult
$Res call({
 String exerciseId, String exerciseName, double maxWeightKg, DateTime? updatedAt
});




}
/// @nodoc
class _$MaxRecordCopyWithImpl<$Res>
    implements $MaxRecordCopyWith<$Res> {
  _$MaxRecordCopyWithImpl(this._self, this._then);

  final MaxRecord _self;
  final $Res Function(MaxRecord) _then;

/// Create a copy of MaxRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? exerciseId = null,Object? exerciseName = null,Object? maxWeightKg = null,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,exerciseName: null == exerciseName ? _self.exerciseName : exerciseName // ignore: cast_nullable_to_non_nullable
as String,maxWeightKg: null == maxWeightKg ? _self.maxWeightKg : maxWeightKg // ignore: cast_nullable_to_non_nullable
as double,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MaxRecord].
extension MaxRecordPatterns on MaxRecord {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaxRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaxRecord() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaxRecord value)  $default,){
final _that = this;
switch (_that) {
case _MaxRecord():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaxRecord value)?  $default,){
final _that = this;
switch (_that) {
case _MaxRecord() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String exerciseId,  String exerciseName,  double maxWeightKg,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaxRecord() when $default != null:
return $default(_that.exerciseId,_that.exerciseName,_that.maxWeightKg,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String exerciseId,  String exerciseName,  double maxWeightKg,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MaxRecord():
return $default(_that.exerciseId,_that.exerciseName,_that.maxWeightKg,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String exerciseId,  String exerciseName,  double maxWeightKg,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MaxRecord() when $default != null:
return $default(_that.exerciseId,_that.exerciseName,_that.maxWeightKg,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaxRecord implements MaxRecord {
  const _MaxRecord({required this.exerciseId, required this.exerciseName, required this.maxWeightKg, this.updatedAt});
  factory _MaxRecord.fromJson(Map<String, dynamic> json) => _$MaxRecordFromJson(json);

@override final  String exerciseId;
@override final  String exerciseName;
@override final  double maxWeightKg;
@override final  DateTime? updatedAt;

/// Create a copy of MaxRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaxRecordCopyWith<_MaxRecord> get copyWith => __$MaxRecordCopyWithImpl<_MaxRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaxRecordToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaxRecord&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&(identical(other.exerciseName, exerciseName) || other.exerciseName == exerciseName)&&(identical(other.maxWeightKg, maxWeightKg) || other.maxWeightKg == maxWeightKg)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,exerciseId,exerciseName,maxWeightKg,updatedAt);

@override
String toString() {
  return 'MaxRecord(exerciseId: $exerciseId, exerciseName: $exerciseName, maxWeightKg: $maxWeightKg, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MaxRecordCopyWith<$Res> implements $MaxRecordCopyWith<$Res> {
  factory _$MaxRecordCopyWith(_MaxRecord value, $Res Function(_MaxRecord) _then) = __$MaxRecordCopyWithImpl;
@override @useResult
$Res call({
 String exerciseId, String exerciseName, double maxWeightKg, DateTime? updatedAt
});




}
/// @nodoc
class __$MaxRecordCopyWithImpl<$Res>
    implements _$MaxRecordCopyWith<$Res> {
  __$MaxRecordCopyWithImpl(this._self, this._then);

  final _MaxRecord _self;
  final $Res Function(_MaxRecord) _then;

/// Create a copy of MaxRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? exerciseId = null,Object? exerciseName = null,Object? maxWeightKg = null,Object? updatedAt = freezed,}) {
  return _then(_MaxRecord(
exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,exerciseName: null == exerciseName ? _self.exerciseName : exerciseName // ignore: cast_nullable_to_non_nullable
as String,maxWeightKg: null == maxWeightKg ? _self.maxWeightKg : maxWeightKg // ignore: cast_nullable_to_non_nullable
as double,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
