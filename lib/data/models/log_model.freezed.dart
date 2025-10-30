// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'log_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LogSet {

 int get reps; double get weightKg; int get restSec; DateTime? get timestamp;
/// Create a copy of LogSet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogSetCopyWith<LogSet> get copyWith => _$LogSetCopyWithImpl<LogSet>(this as LogSet, _$identity);

  /// Serializes this LogSet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogSet&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.restSec, restSec) || other.restSec == restSec)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reps,weightKg,restSec,timestamp);

@override
String toString() {
  return 'LogSet(reps: $reps, weightKg: $weightKg, restSec: $restSec, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $LogSetCopyWith<$Res>  {
  factory $LogSetCopyWith(LogSet value, $Res Function(LogSet) _then) = _$LogSetCopyWithImpl;
@useResult
$Res call({
 int reps, double weightKg, int restSec, DateTime? timestamp
});




}
/// @nodoc
class _$LogSetCopyWithImpl<$Res>
    implements $LogSetCopyWith<$Res> {
  _$LogSetCopyWithImpl(this._self, this._then);

  final LogSet _self;
  final $Res Function(LogSet) _then;

/// Create a copy of LogSet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reps = null,Object? weightKg = null,Object? restSec = null,Object? timestamp = freezed,}) {
  return _then(_self.copyWith(
reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,restSec: null == restSec ? _self.restSec : restSec // ignore: cast_nullable_to_non_nullable
as int,timestamp: freezed == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [LogSet].
extension LogSetPatterns on LogSet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogSet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogSet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogSet value)  $default,){
final _that = this;
switch (_that) {
case _LogSet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogSet value)?  $default,){
final _that = this;
switch (_that) {
case _LogSet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int reps,  double weightKg,  int restSec,  DateTime? timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogSet() when $default != null:
return $default(_that.reps,_that.weightKg,_that.restSec,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int reps,  double weightKg,  int restSec,  DateTime? timestamp)  $default,) {final _that = this;
switch (_that) {
case _LogSet():
return $default(_that.reps,_that.weightKg,_that.restSec,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int reps,  double weightKg,  int restSec,  DateTime? timestamp)?  $default,) {final _that = this;
switch (_that) {
case _LogSet() when $default != null:
return $default(_that.reps,_that.weightKg,_that.restSec,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LogSet implements LogSet {
  const _LogSet({required this.reps, required this.weightKg, required this.restSec, this.timestamp});
  factory _LogSet.fromJson(Map<String, dynamic> json) => _$LogSetFromJson(json);

@override final  int reps;
@override final  double weightKg;
@override final  int restSec;
@override final  DateTime? timestamp;

/// Create a copy of LogSet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogSetCopyWith<_LogSet> get copyWith => __$LogSetCopyWithImpl<_LogSet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LogSetToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogSet&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.restSec, restSec) || other.restSec == restSec)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reps,weightKg,restSec,timestamp);

@override
String toString() {
  return 'LogSet(reps: $reps, weightKg: $weightKg, restSec: $restSec, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$LogSetCopyWith<$Res> implements $LogSetCopyWith<$Res> {
  factory _$LogSetCopyWith(_LogSet value, $Res Function(_LogSet) _then) = __$LogSetCopyWithImpl;
@override @useResult
$Res call({
 int reps, double weightKg, int restSec, DateTime? timestamp
});




}
/// @nodoc
class __$LogSetCopyWithImpl<$Res>
    implements _$LogSetCopyWith<$Res> {
  __$LogSetCopyWithImpl(this._self, this._then);

  final _LogSet _self;
  final $Res Function(_LogSet) _then;

/// Create a copy of LogSet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reps = null,Object? weightKg = null,Object? restSec = null,Object? timestamp = freezed,}) {
  return _then(_LogSet(
reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,restSec: null == restSec ? _self.restSec : restSec // ignore: cast_nullable_to_non_nullable
as int,timestamp: freezed == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$LogEntry {

 String get exerciseId; List<LogSet> get sets;
/// Create a copy of LogEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogEntryCopyWith<LogEntry> get copyWith => _$LogEntryCopyWithImpl<LogEntry>(this as LogEntry, _$identity);

  /// Serializes this LogEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogEntry&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&const DeepCollectionEquality().equals(other.sets, sets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,exerciseId,const DeepCollectionEquality().hash(sets));

@override
String toString() {
  return 'LogEntry(exerciseId: $exerciseId, sets: $sets)';
}


}

/// @nodoc
abstract mixin class $LogEntryCopyWith<$Res>  {
  factory $LogEntryCopyWith(LogEntry value, $Res Function(LogEntry) _then) = _$LogEntryCopyWithImpl;
@useResult
$Res call({
 String exerciseId, List<LogSet> sets
});




}
/// @nodoc
class _$LogEntryCopyWithImpl<$Res>
    implements $LogEntryCopyWith<$Res> {
  _$LogEntryCopyWithImpl(this._self, this._then);

  final LogEntry _self;
  final $Res Function(LogEntry) _then;

/// Create a copy of LogEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? exerciseId = null,Object? sets = null,}) {
  return _then(_self.copyWith(
exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as List<LogSet>,
  ));
}

}


/// Adds pattern-matching-related methods to [LogEntry].
extension LogEntryPatterns on LogEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogEntry value)  $default,){
final _that = this;
switch (_that) {
case _LogEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogEntry value)?  $default,){
final _that = this;
switch (_that) {
case _LogEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String exerciseId,  List<LogSet> sets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogEntry() when $default != null:
return $default(_that.exerciseId,_that.sets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String exerciseId,  List<LogSet> sets)  $default,) {final _that = this;
switch (_that) {
case _LogEntry():
return $default(_that.exerciseId,_that.sets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String exerciseId,  List<LogSet> sets)?  $default,) {final _that = this;
switch (_that) {
case _LogEntry() when $default != null:
return $default(_that.exerciseId,_that.sets);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LogEntry implements LogEntry {
  const _LogEntry({required this.exerciseId, final  List<LogSet> sets = const <LogSet>[]}): _sets = sets;
  factory _LogEntry.fromJson(Map<String, dynamic> json) => _$LogEntryFromJson(json);

@override final  String exerciseId;
 final  List<LogSet> _sets;
@override@JsonKey() List<LogSet> get sets {
  if (_sets is EqualUnmodifiableListView) return _sets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sets);
}


/// Create a copy of LogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogEntryCopyWith<_LogEntry> get copyWith => __$LogEntryCopyWithImpl<_LogEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LogEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogEntry&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&const DeepCollectionEquality().equals(other._sets, _sets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,exerciseId,const DeepCollectionEquality().hash(_sets));

@override
String toString() {
  return 'LogEntry(exerciseId: $exerciseId, sets: $sets)';
}


}

/// @nodoc
abstract mixin class _$LogEntryCopyWith<$Res> implements $LogEntryCopyWith<$Res> {
  factory _$LogEntryCopyWith(_LogEntry value, $Res Function(_LogEntry) _then) = __$LogEntryCopyWithImpl;
@override @useResult
$Res call({
 String exerciseId, List<LogSet> sets
});




}
/// @nodoc
class __$LogEntryCopyWithImpl<$Res>
    implements _$LogEntryCopyWith<$Res> {
  __$LogEntryCopyWithImpl(this._self, this._then);

  final _LogEntry _self;
  final $Res Function(_LogEntry) _then;

/// Create a copy of LogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? exerciseId = null,Object? sets = null,}) {
  return _then(_LogEntry(
exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,sets: null == sets ? _self._sets : sets // ignore: cast_nullable_to_non_nullable
as List<LogSet>,
  ));
}


}


/// @nodoc
mixin _$WorkoutLog {

 String get id; String get athleteId; String get workoutId; DateTime? get startedAt; DateTime? get completedAt; List<LogEntry> get entries;
/// Create a copy of WorkoutLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutLogCopyWith<WorkoutLog> get copyWith => _$WorkoutLogCopyWithImpl<WorkoutLog>(this as WorkoutLog, _$identity);

  /// Serializes this WorkoutLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutLog&&(identical(other.id, id) || other.id == id)&&(identical(other.athleteId, athleteId) || other.athleteId == athleteId)&&(identical(other.workoutId, workoutId) || other.workoutId == workoutId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&const DeepCollectionEquality().equals(other.entries, entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,athleteId,workoutId,startedAt,completedAt,const DeepCollectionEquality().hash(entries));

@override
String toString() {
  return 'WorkoutLog(id: $id, athleteId: $athleteId, workoutId: $workoutId, startedAt: $startedAt, completedAt: $completedAt, entries: $entries)';
}


}

/// @nodoc
abstract mixin class $WorkoutLogCopyWith<$Res>  {
  factory $WorkoutLogCopyWith(WorkoutLog value, $Res Function(WorkoutLog) _then) = _$WorkoutLogCopyWithImpl;
@useResult
$Res call({
 String id, String athleteId, String workoutId, DateTime? startedAt, DateTime? completedAt, List<LogEntry> entries
});




}
/// @nodoc
class _$WorkoutLogCopyWithImpl<$Res>
    implements $WorkoutLogCopyWith<$Res> {
  _$WorkoutLogCopyWithImpl(this._self, this._then);

  final WorkoutLog _self;
  final $Res Function(WorkoutLog) _then;

/// Create a copy of WorkoutLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? athleteId = null,Object? workoutId = null,Object? startedAt = freezed,Object? completedAt = freezed,Object? entries = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,athleteId: null == athleteId ? _self.athleteId : athleteId // ignore: cast_nullable_to_non_nullable
as String,workoutId: null == workoutId ? _self.workoutId : workoutId // ignore: cast_nullable_to_non_nullable
as String,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<LogEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkoutLog].
extension WorkoutLogPatterns on WorkoutLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkoutLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkoutLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkoutLog value)  $default,){
final _that = this;
switch (_that) {
case _WorkoutLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkoutLog value)?  $default,){
final _that = this;
switch (_that) {
case _WorkoutLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String athleteId,  String workoutId,  DateTime? startedAt,  DateTime? completedAt,  List<LogEntry> entries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkoutLog() when $default != null:
return $default(_that.id,_that.athleteId,_that.workoutId,_that.startedAt,_that.completedAt,_that.entries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String athleteId,  String workoutId,  DateTime? startedAt,  DateTime? completedAt,  List<LogEntry> entries)  $default,) {final _that = this;
switch (_that) {
case _WorkoutLog():
return $default(_that.id,_that.athleteId,_that.workoutId,_that.startedAt,_that.completedAt,_that.entries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String athleteId,  String workoutId,  DateTime? startedAt,  DateTime? completedAt,  List<LogEntry> entries)?  $default,) {final _that = this;
switch (_that) {
case _WorkoutLog() when $default != null:
return $default(_that.id,_that.athleteId,_that.workoutId,_that.startedAt,_that.completedAt,_that.entries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkoutLog implements WorkoutLog {
  const _WorkoutLog({required this.id, required this.athleteId, required this.workoutId, this.startedAt, this.completedAt, final  List<LogEntry> entries = const <LogEntry>[]}): _entries = entries;
  factory _WorkoutLog.fromJson(Map<String, dynamic> json) => _$WorkoutLogFromJson(json);

@override final  String id;
@override final  String athleteId;
@override final  String workoutId;
@override final  DateTime? startedAt;
@override final  DateTime? completedAt;
 final  List<LogEntry> _entries;
@override@JsonKey() List<LogEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


/// Create a copy of WorkoutLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutLogCopyWith<_WorkoutLog> get copyWith => __$WorkoutLogCopyWithImpl<_WorkoutLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkoutLogToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkoutLog&&(identical(other.id, id) || other.id == id)&&(identical(other.athleteId, athleteId) || other.athleteId == athleteId)&&(identical(other.workoutId, workoutId) || other.workoutId == workoutId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&const DeepCollectionEquality().equals(other._entries, _entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,athleteId,workoutId,startedAt,completedAt,const DeepCollectionEquality().hash(_entries));

@override
String toString() {
  return 'WorkoutLog(id: $id, athleteId: $athleteId, workoutId: $workoutId, startedAt: $startedAt, completedAt: $completedAt, entries: $entries)';
}


}

/// @nodoc
abstract mixin class _$WorkoutLogCopyWith<$Res> implements $WorkoutLogCopyWith<$Res> {
  factory _$WorkoutLogCopyWith(_WorkoutLog value, $Res Function(_WorkoutLog) _then) = __$WorkoutLogCopyWithImpl;
@override @useResult
$Res call({
 String id, String athleteId, String workoutId, DateTime? startedAt, DateTime? completedAt, List<LogEntry> entries
});




}
/// @nodoc
class __$WorkoutLogCopyWithImpl<$Res>
    implements _$WorkoutLogCopyWith<$Res> {
  __$WorkoutLogCopyWithImpl(this._self, this._then);

  final _WorkoutLog _self;
  final $Res Function(_WorkoutLog) _then;

/// Create a copy of WorkoutLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? athleteId = null,Object? workoutId = null,Object? startedAt = freezed,Object? completedAt = freezed,Object? entries = null,}) {
  return _then(_WorkoutLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,athleteId: null == athleteId ? _self.athleteId : athleteId // ignore: cast_nullable_to_non_nullable
as String,workoutId: null == workoutId ? _self.workoutId : workoutId // ignore: cast_nullable_to_non_nullable
as String,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<LogEntry>,
  ));
}


}

// dart format on
