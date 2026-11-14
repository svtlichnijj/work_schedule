// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppointmentFilter {

 int? get employeeId; int? get clientId; int? get roomId; bool get includeCancelled; bool get withDeleted;
/// Create a copy of AppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppointmentFilterCopyWith<AppointmentFilter> get copyWith => _$AppointmentFilterCopyWithImpl<AppointmentFilter>(this as AppointmentFilter, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppointmentFilter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppointmentFilter&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.clientId, _this.clientId) || other.clientId == _this.clientId)&&(identical(other.roomId, _this.roomId) || other.roomId == _this.roomId)&&(identical(other.includeCancelled, _this.includeCancelled) || other.includeCancelled == _this.includeCancelled)&&(identical(other.withDeleted, _this.withDeleted) || other.withDeleted == _this.withDeleted));
}


@override
int get hashCode {
  final _this = this as AppointmentFilter;
  return Object.hash(runtimeType,_this.employeeId,_this.clientId,_this.roomId,_this.includeCancelled,_this.withDeleted);
}

@override
String toString() {
  final _this = this as AppointmentFilter;
  return 'AppointmentFilter(employeeId: ${_this.employeeId}, clientId: ${_this.clientId}, roomId: ${_this.roomId}, includeCancelled: ${_this.includeCancelled}, withDeleted: ${_this.withDeleted})';
}


}

/// @nodoc
abstract mixin class $AppointmentFilterCopyWith<$Res>  {
  factory $AppointmentFilterCopyWith(AppointmentFilter value, $Res Function(AppointmentFilter) _then) = _$AppointmentFilterCopyWithImpl;
@useResult
$Res call({
 int? employeeId, int? clientId, int? roomId, bool includeCancelled, bool withDeleted
});




}
/// @nodoc
class _$AppointmentFilterCopyWithImpl<$Res>
    implements $AppointmentFilterCopyWith<$Res> {
  _$AppointmentFilterCopyWithImpl(this._self, this._then);

  final AppointmentFilter _self;
  final $Res Function(AppointmentFilter) _then;

/// Create a copy of AppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = freezed,Object? clientId = freezed,Object? roomId = freezed,Object? includeCancelled = null,Object? withDeleted = null,}) {
  return _then(AppointmentFilter(
employeeId: freezed == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as int?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as int?,roomId: freezed == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as int?,includeCancelled: null == includeCancelled ? _self.includeCancelled : includeCancelled // ignore: cast_nullable_to_non_nullable
as bool,withDeleted: null == withDeleted ? _self.withDeleted : withDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppointmentFilter].
extension AppointmentFilterPatterns on AppointmentFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppointmentFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppointmentFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppointmentFilter value)  $default,){
final _that = this;
switch (_that) {
case _AppointmentFilter():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppointmentFilter value)?  $default,){
final _that = this;
switch (_that) {
case _AppointmentFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? employeeId,  int? clientId,  int? roomId,  bool includeCancelled,  bool withDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppointmentFilter() when $default != null:
return $default(_that.employeeId,_that.clientId,_that.roomId,_that.includeCancelled,_that.withDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? employeeId,  int? clientId,  int? roomId,  bool includeCancelled,  bool withDeleted)  $default,) {final _that = this;
switch (_that) {
case _AppointmentFilter():
return $default(_that.employeeId,_that.clientId,_that.roomId,_that.includeCancelled,_that.withDeleted);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? employeeId,  int? clientId,  int? roomId,  bool includeCancelled,  bool withDeleted)?  $default,) {final _that = this;
switch (_that) {
case _AppointmentFilter() when $default != null:
return $default(_that.employeeId,_that.clientId,_that.roomId,_that.includeCancelled,_that.withDeleted);case _:
  return null;

}
}

}

/// @nodoc


class _AppointmentFilter implements AppointmentFilter {
  const _AppointmentFilter({this.employeeId, this.clientId, this.roomId, this.includeCancelled = false, this.withDeleted = false});
  

@override final  int? employeeId;
@override final  int? clientId;
@override final  int? roomId;
@override@JsonKey() final  bool includeCancelled;
@override@JsonKey() final  bool withDeleted;

/// Create a copy of AppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppointmentFilterCopyWith<_AppointmentFilter> get copyWith => __$AppointmentFilterCopyWithImpl<_AppointmentFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppointmentFilter&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.includeCancelled, includeCancelled) || other.includeCancelled == includeCancelled)&&(identical(other.withDeleted, withDeleted) || other.withDeleted == withDeleted));
}


@override
int get hashCode {
    return Object.hash(runtimeType,employeeId,clientId,roomId,includeCancelled,withDeleted);
}

@override
String toString() {
    return 'AppointmentFilter(employeeId: $employeeId, clientId: $clientId, roomId: $roomId, includeCancelled: $includeCancelled, withDeleted: $withDeleted)';
}


}

/// @nodoc
abstract mixin class _$AppointmentFilterCopyWith<$Res> implements $AppointmentFilterCopyWith<$Res> {
  factory _$AppointmentFilterCopyWith(_AppointmentFilter value, $Res Function(_AppointmentFilter) _then) = __$AppointmentFilterCopyWithImpl;
@override @useResult
$Res call({
 int? employeeId, int? clientId, int? roomId, bool includeCancelled, bool withDeleted
});




}
/// @nodoc
class __$AppointmentFilterCopyWithImpl<$Res>
    implements _$AppointmentFilterCopyWith<$Res> {
  __$AppointmentFilterCopyWithImpl(this._self, this._then);

  final _AppointmentFilter _self;
  final $Res Function(_AppointmentFilter) _then;

/// Create a copy of AppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = freezed,Object? clientId = freezed,Object? roomId = freezed,Object? includeCancelled = null,Object? withDeleted = null,}) {
  return _then(_AppointmentFilter(
employeeId: freezed == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as int?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as int?,roomId: freezed == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as int?,includeCancelled: null == includeCancelled ? _self.includeCancelled : includeCancelled // ignore: cast_nullable_to_non_nullable
as bool,withDeleted: null == withDeleted ? _self.withDeleted : withDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
