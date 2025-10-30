// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkoutItem {

 String get exerciseId; int get order; List<int> get setSchema; int? get restSecOverride; String? get note;
/// Create a copy of WorkoutItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutItemCopyWith<WorkoutItem> get copyWith => _$WorkoutItemCopyWithImpl<WorkoutItem>(this as WorkoutItem, _$identity);

  /// Serializes this WorkoutItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutItem&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&(identical(other.order, order) || other.order == order)&&const DeepCollectionEquality().equals(other.setSchema, setSchema)&&(identical(other.restSecOverride, restSecOverride) || other.restSecOverride == restSecOverride)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,exerciseId,order,const DeepCollectionEquality().hash(setSchema),restSecOverride,note);

@override
String toString() {
  return 'WorkoutItem(exerciseId: $exerciseId, order: $order, setSchema: $setSchema, restSecOverride: $restSecOverride, note: $note)';
}


}

/// @nodoc
abstract mixin class $WorkoutItemCopyWith<$Res>  {
  factory $WorkoutItemCopyWith(WorkoutItem value, $Res Function(WorkoutItem) _then) = _$WorkoutItemCopyWithImpl;
@useResult
$Res call({
 String exerciseId, int order, List<int> setSchema, int? restSecOverride, String? note
});




}
/// @nodoc
class _$WorkoutItemCopyWithImpl<$Res>
    implements $WorkoutItemCopyWith<$Res> {
  _$WorkoutItemCopyWithImpl(this._self, this._then);

  final WorkoutItem _self;
  final $Res Function(WorkoutItem) _then;

/// Create a copy of WorkoutItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? exerciseId = null,Object? order = null,Object? setSchema = null,Object? restSecOverride = freezed,Object? note = freezed,}) {
  return _then(_self.copyWith(
exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,setSchema: null == setSchema ? _self.setSchema : setSchema // ignore: cast_nullable_to_non_nullable
as List<int>,restSecOverride: freezed == restSecOverride ? _self.restSecOverride : restSecOverride // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkoutItem].
extension WorkoutItemPatterns on WorkoutItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkoutItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkoutItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkoutItem value)  $default,){
final _that = this;
switch (_that) {
case _WorkoutItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkoutItem value)?  $default,){
final _that = this;
switch (_that) {
case _WorkoutItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String exerciseId,  int order,  List<int> setSchema,  int? restSecOverride,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkoutItem() when $default != null:
return $default(_that.exerciseId,_that.order,_that.setSchema,_that.restSecOverride,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String exerciseId,  int order,  List<int> setSchema,  int? restSecOverride,  String? note)  $default,) {final _that = this;
switch (_that) {
case _WorkoutItem():
return $default(_that.exerciseId,_that.order,_that.setSchema,_that.restSecOverride,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String exerciseId,  int order,  List<int> setSchema,  int? restSecOverride,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _WorkoutItem() when $default != null:
return $default(_that.exerciseId,_that.order,_that.setSchema,_that.restSecOverride,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkoutItem implements WorkoutItem {
  const _WorkoutItem({required this.exerciseId, required this.order, final  List<int> setSchema = const <int>[], this.restSecOverride, this.note}): _setSchema = setSchema;
  factory _WorkoutItem.fromJson(Map<String, dynamic> json) => _$WorkoutItemFromJson(json);

@override final  String exerciseId;
@override final  int order;
 final  List<int> _setSchema;
@override@JsonKey() List<int> get setSchema {
  if (_setSchema is EqualUnmodifiableListView) return _setSchema;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_setSchema);
}

@override final  int? restSecOverride;
@override final  String? note;

/// Create a copy of WorkoutItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutItemCopyWith<_WorkoutItem> get copyWith => __$WorkoutItemCopyWithImpl<_WorkoutItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkoutItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkoutItem&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&(identical(other.order, order) || other.order == order)&&const DeepCollectionEquality().equals(other._setSchema, _setSchema)&&(identical(other.restSecOverride, restSecOverride) || other.restSecOverride == restSecOverride)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,exerciseId,order,const DeepCollectionEquality().hash(_setSchema),restSecOverride,note);

@override
String toString() {
  return 'WorkoutItem(exerciseId: $exerciseId, order: $order, setSchema: $setSchema, restSecOverride: $restSecOverride, note: $note)';
}


}

/// @nodoc
abstract mixin class _$WorkoutItemCopyWith<$Res> implements $WorkoutItemCopyWith<$Res> {
  factory _$WorkoutItemCopyWith(_WorkoutItem value, $Res Function(_WorkoutItem) _then) = __$WorkoutItemCopyWithImpl;
@override @useResult
$Res call({
 String exerciseId, int order, List<int> setSchema, int? restSecOverride, String? note
});




}
/// @nodoc
class __$WorkoutItemCopyWithImpl<$Res>
    implements _$WorkoutItemCopyWith<$Res> {
  __$WorkoutItemCopyWithImpl(this._self, this._then);

  final _WorkoutItem _self;
  final $Res Function(_WorkoutItem) _then;

/// Create a copy of WorkoutItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? exerciseId = null,Object? order = null,Object? setSchema = null,Object? restSecOverride = freezed,Object? note = freezed,}) {
  return _then(_WorkoutItem(
exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,setSchema: null == setSchema ? _self._setSchema : setSchema // ignore: cast_nullable_to_non_nullable
as List<int>,restSecOverride: freezed == restSecOverride ? _self.restSecOverride : restSecOverride // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Workout {

 String get id; String get title; String get letter; String get createdByTrainerId; List<WorkoutItem> get exerciseItems;
/// Create a copy of Workout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutCopyWith<Workout> get copyWith => _$WorkoutCopyWithImpl<Workout>(this as Workout, _$identity);

  /// Serializes this Workout to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Workout&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.letter, letter) || other.letter == letter)&&(identical(other.createdByTrainerId, createdByTrainerId) || other.createdByTrainerId == createdByTrainerId)&&const DeepCollectionEquality().equals(other.exerciseItems, exerciseItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,letter,createdByTrainerId,const DeepCollectionEquality().hash(exerciseItems));

@override
String toString() {
  return 'Workout(id: $id, title: $title, letter: $letter, createdByTrainerId: $createdByTrainerId, exerciseItems: $exerciseItems)';
}


}

/// @nodoc
abstract mixin class $WorkoutCopyWith<$Res>  {
  factory $WorkoutCopyWith(Workout value, $Res Function(Workout) _then) = _$WorkoutCopyWithImpl;
@useResult
$Res call({
 String id, String title, String letter, String createdByTrainerId, List<WorkoutItem> exerciseItems
});




}
/// @nodoc
class _$WorkoutCopyWithImpl<$Res>
    implements $WorkoutCopyWith<$Res> {
  _$WorkoutCopyWithImpl(this._self, this._then);

  final Workout _self;
  final $Res Function(Workout) _then;

/// Create a copy of Workout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? letter = null,Object? createdByTrainerId = null,Object? exerciseItems = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,letter: null == letter ? _self.letter : letter // ignore: cast_nullable_to_non_nullable
as String,createdByTrainerId: null == createdByTrainerId ? _self.createdByTrainerId : createdByTrainerId // ignore: cast_nullable_to_non_nullable
as String,exerciseItems: null == exerciseItems ? _self.exerciseItems : exerciseItems // ignore: cast_nullable_to_non_nullable
as List<WorkoutItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [Workout].
extension WorkoutPatterns on Workout {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Workout value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Workout() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Workout value)  $default,){
final _that = this;
switch (_that) {
case _Workout():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Workout value)?  $default,){
final _that = this;
switch (_that) {
case _Workout() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String letter,  String createdByTrainerId,  List<WorkoutItem> exerciseItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Workout() when $default != null:
return $default(_that.id,_that.title,_that.letter,_that.createdByTrainerId,_that.exerciseItems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String letter,  String createdByTrainerId,  List<WorkoutItem> exerciseItems)  $default,) {final _that = this;
switch (_that) {
case _Workout():
return $default(_that.id,_that.title,_that.letter,_that.createdByTrainerId,_that.exerciseItems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String letter,  String createdByTrainerId,  List<WorkoutItem> exerciseItems)?  $default,) {final _that = this;
switch (_that) {
case _Workout() when $default != null:
return $default(_that.id,_that.title,_that.letter,_that.createdByTrainerId,_that.exerciseItems);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Workout implements Workout {
  const _Workout({required this.id, required this.title, required this.letter, required this.createdByTrainerId, final  List<WorkoutItem> exerciseItems = const <WorkoutItem>[]}): _exerciseItems = exerciseItems;
  factory _Workout.fromJson(Map<String, dynamic> json) => _$WorkoutFromJson(json);

@override final  String id;
@override final  String title;
@override final  String letter;
@override final  String createdByTrainerId;
 final  List<WorkoutItem> _exerciseItems;
@override@JsonKey() List<WorkoutItem> get exerciseItems {
  if (_exerciseItems is EqualUnmodifiableListView) return _exerciseItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exerciseItems);
}


/// Create a copy of Workout
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutCopyWith<_Workout> get copyWith => __$WorkoutCopyWithImpl<_Workout>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkoutToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Workout&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.letter, letter) || other.letter == letter)&&(identical(other.createdByTrainerId, createdByTrainerId) || other.createdByTrainerId == createdByTrainerId)&&const DeepCollectionEquality().equals(other._exerciseItems, _exerciseItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,letter,createdByTrainerId,const DeepCollectionEquality().hash(_exerciseItems));

@override
String toString() {
  return 'Workout(id: $id, title: $title, letter: $letter, createdByTrainerId: $createdByTrainerId, exerciseItems: $exerciseItems)';
}


}

/// @nodoc
abstract mixin class _$WorkoutCopyWith<$Res> implements $WorkoutCopyWith<$Res> {
  factory _$WorkoutCopyWith(_Workout value, $Res Function(_Workout) _then) = __$WorkoutCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String letter, String createdByTrainerId, List<WorkoutItem> exerciseItems
});




}
/// @nodoc
class __$WorkoutCopyWithImpl<$Res>
    implements _$WorkoutCopyWith<$Res> {
  __$WorkoutCopyWithImpl(this._self, this._then);

  final _Workout _self;
  final $Res Function(_Workout) _then;

/// Create a copy of Workout
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? letter = null,Object? createdByTrainerId = null,Object? exerciseItems = null,}) {
  return _then(_Workout(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,letter: null == letter ? _self.letter : letter // ignore: cast_nullable_to_non_nullable
as String,createdByTrainerId: null == createdByTrainerId ? _self.createdByTrainerId : createdByTrainerId // ignore: cast_nullable_to_non_nullable
as String,exerciseItems: null == exerciseItems ? _self._exerciseItems : exerciseItems // ignore: cast_nullable_to_non_nullable
as List<WorkoutItem>,
  ));
}


}

// dart format on
