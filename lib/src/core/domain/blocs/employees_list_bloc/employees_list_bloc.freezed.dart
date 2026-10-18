// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employees_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EmployeesListEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeesListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EmployeesListEvent()';
}


}

/// @nodoc
class $EmployeesListEventCopyWith<$Res>  {
$EmployeesListEventCopyWith(EmployeesListEvent _, $Res Function(EmployeesListEvent) __);
}


/// Adds pattern-matching-related methods to [EmployeesListEvent].
extension EmployeesListEventPatterns on EmployeesListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _Refreshed value)?  refreshed,TResult Function( _ToggleIncludeDeleted value)?  toggleIncludeDeleted,TResult Function( _SoftDeleted value)?  softDeleted,TResult Function( _Restored value)?  restored,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _Refreshed() when refreshed != null:
return refreshed(_that);case _ToggleIncludeDeleted() when toggleIncludeDeleted != null:
return toggleIncludeDeleted(_that);case _SoftDeleted() when softDeleted != null:
return softDeleted(_that);case _Restored() when restored != null:
return restored(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _Refreshed value)  refreshed,required TResult Function( _ToggleIncludeDeleted value)  toggleIncludeDeleted,required TResult Function( _SoftDeleted value)  softDeleted,required TResult Function( _Restored value)  restored,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _Refreshed():
return refreshed(_that);case _ToggleIncludeDeleted():
return toggleIncludeDeleted(_that);case _SoftDeleted():
return softDeleted(_that);case _Restored():
return restored(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _Refreshed value)?  refreshed,TResult? Function( _ToggleIncludeDeleted value)?  toggleIncludeDeleted,TResult? Function( _SoftDeleted value)?  softDeleted,TResult? Function( _Restored value)?  restored,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _Refreshed() when refreshed != null:
return refreshed(_that);case _ToggleIncludeDeleted() when toggleIncludeDeleted != null:
return toggleIncludeDeleted(_that);case _SoftDeleted() when softDeleted != null:
return softDeleted(_that);case _Restored() when restored != null:
return restored(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String? nameLike)?  refreshed,TResult Function()?  toggleIncludeDeleted,TResult Function( int employeeId)?  softDeleted,TResult Function( int employeeId)?  restored,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _Refreshed() when refreshed != null:
return refreshed(_that.nameLike);case _ToggleIncludeDeleted() when toggleIncludeDeleted != null:
return toggleIncludeDeleted();case _SoftDeleted() when softDeleted != null:
return softDeleted(_that.employeeId);case _Restored() when restored != null:
return restored(_that.employeeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String? nameLike)  refreshed,required TResult Function()  toggleIncludeDeleted,required TResult Function( int employeeId)  softDeleted,required TResult Function( int employeeId)  restored,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _Refreshed():
return refreshed(_that.nameLike);case _ToggleIncludeDeleted():
return toggleIncludeDeleted();case _SoftDeleted():
return softDeleted(_that.employeeId);case _Restored():
return restored(_that.employeeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String? nameLike)?  refreshed,TResult? Function()?  toggleIncludeDeleted,TResult? Function( int employeeId)?  softDeleted,TResult? Function( int employeeId)?  restored,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _Refreshed() when refreshed != null:
return refreshed(_that.nameLike);case _ToggleIncludeDeleted() when toggleIncludeDeleted != null:
return toggleIncludeDeleted();case _SoftDeleted() when softDeleted != null:
return softDeleted(_that.employeeId);case _Restored() when restored != null:
return restored(_that.employeeId);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements EmployeesListEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EmployeesListEvent.started()';
}


}




/// @nodoc


class _Refreshed implements EmployeesListEvent {
  const _Refreshed({this.nameLike});
  

 final  String? nameLike;

/// Create a copy of EmployeesListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RefreshedCopyWith<_Refreshed> get copyWith => __$RefreshedCopyWithImpl<_Refreshed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Refreshed&&(identical(other.nameLike, nameLike) || other.nameLike == nameLike));
}


@override
int get hashCode {
    return Object.hash(runtimeType,nameLike);
}

@override
String toString() {
    return 'EmployeesListEvent.refreshed(nameLike: $nameLike)';
}


}

/// @nodoc
abstract mixin class _$RefreshedCopyWith<$Res> implements $EmployeesListEventCopyWith<$Res> {
  factory _$RefreshedCopyWith(_Refreshed value, $Res Function(_Refreshed) _then) = __$RefreshedCopyWithImpl;
@useResult
$Res call({
 String? nameLike
});




}
/// @nodoc
class __$RefreshedCopyWithImpl<$Res>
    implements _$RefreshedCopyWith<$Res> {
  __$RefreshedCopyWithImpl(this._self, this._then);

  final _Refreshed _self;
  final $Res Function(_Refreshed) _then;

/// Create a copy of EmployeesListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? nameLike = freezed,}) {
  return _then(_Refreshed(
nameLike: freezed == nameLike ? _self.nameLike : nameLike // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _ToggleIncludeDeleted implements EmployeesListEvent {
  const _ToggleIncludeDeleted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleIncludeDeleted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EmployeesListEvent.toggleIncludeDeleted()';
}


}




/// @nodoc


class _SoftDeleted implements EmployeesListEvent {
  const _SoftDeleted({required this.employeeId});
  

 final  int employeeId;

/// Create a copy of EmployeesListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SoftDeletedCopyWith<_SoftDeleted> get copyWith => __$SoftDeletedCopyWithImpl<_SoftDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SoftDeleted&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,employeeId);
}

@override
String toString() {
    return 'EmployeesListEvent.softDeleted(employeeId: $employeeId)';
}


}

/// @nodoc
abstract mixin class _$SoftDeletedCopyWith<$Res> implements $EmployeesListEventCopyWith<$Res> {
  factory _$SoftDeletedCopyWith(_SoftDeleted value, $Res Function(_SoftDeleted) _then) = __$SoftDeletedCopyWithImpl;
@useResult
$Res call({
 int employeeId
});




}
/// @nodoc
class __$SoftDeletedCopyWithImpl<$Res>
    implements _$SoftDeletedCopyWith<$Res> {
  __$SoftDeletedCopyWithImpl(this._self, this._then);

  final _SoftDeleted _self;
  final $Res Function(_SoftDeleted) _then;

/// Create a copy of EmployeesListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? employeeId = null,}) {
  return _then(_SoftDeleted(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _Restored implements EmployeesListEvent {
  const _Restored({required this.employeeId});
  

 final  int employeeId;

/// Create a copy of EmployeesListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestoredCopyWith<_Restored> get copyWith => __$RestoredCopyWithImpl<_Restored>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Restored&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,employeeId);
}

@override
String toString() {
    return 'EmployeesListEvent.restored(employeeId: $employeeId)';
}


}

/// @nodoc
abstract mixin class _$RestoredCopyWith<$Res> implements $EmployeesListEventCopyWith<$Res> {
  factory _$RestoredCopyWith(_Restored value, $Res Function(_Restored) _then) = __$RestoredCopyWithImpl;
@useResult
$Res call({
 int employeeId
});




}
/// @nodoc
class __$RestoredCopyWithImpl<$Res>
    implements _$RestoredCopyWith<$Res> {
  __$RestoredCopyWithImpl(this._self, this._then);

  final _Restored _self;
  final $Res Function(_Restored) _then;

/// Create a copy of EmployeesListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? employeeId = null,}) {
  return _then(_Restored(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$EmployeesListState {

 bool get includeDeleted; String? get nameLike;
/// Create a copy of EmployeesListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeesListStateCopyWith<EmployeesListState> get copyWith => _$EmployeesListStateCopyWithImpl<EmployeesListState>(this as EmployeesListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EmployeesListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeesListState&&(identical(other.includeDeleted, _this.includeDeleted) || other.includeDeleted == _this.includeDeleted)&&(identical(other.nameLike, _this.nameLike) || other.nameLike == _this.nameLike));
}


@override
int get hashCode {
  final _this = this as EmployeesListState;
  return Object.hash(runtimeType,_this.includeDeleted,_this.nameLike);
}

@override
String toString() {
  final _this = this as EmployeesListState;
  return 'EmployeesListState(includeDeleted: ${_this.includeDeleted}, nameLike: ${_this.nameLike})';
}


}

/// @nodoc
abstract mixin class $EmployeesListStateCopyWith<$Res>  {
  factory $EmployeesListStateCopyWith(EmployeesListState value, $Res Function(EmployeesListState) _then) = _$EmployeesListStateCopyWithImpl;
@useResult
$Res call({
 bool includeDeleted, String? nameLike
});




}
/// @nodoc
class _$EmployeesListStateCopyWithImpl<$Res>
    implements $EmployeesListStateCopyWith<$Res> {
  _$EmployeesListStateCopyWithImpl(this._self, this._then);

  final EmployeesListState _self;
  final $Res Function(EmployeesListState) _then;

/// Create a copy of EmployeesListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? includeDeleted = null,Object? nameLike = freezed,}) {
  return _then(_self.copyWith(
includeDeleted: null == includeDeleted ? _self.includeDeleted : includeDeleted // ignore: cast_nullable_to_non_nullable
as bool,nameLike: freezed == nameLike ? _self.nameLike : nameLike // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EmployeesListState].
extension EmployeesListStatePatterns on EmployeesListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Failure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Failure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Failure value)  failure,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _Failure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Failure value)?  failure,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Failure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool includeDeleted,  String? nameLike)?  initial,TResult Function( bool includeDeleted,  String? nameLike)?  loading,TResult Function( List<Employee> employees,  bool includeDeleted,  String? nameLike)?  loaded,TResult Function( String message,  bool includeDeleted,  String? nameLike)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.includeDeleted,_that.nameLike);case _Loading() when loading != null:
return loading(_that.includeDeleted,_that.nameLike);case _Loaded() when loaded != null:
return loaded(_that.employees,_that.includeDeleted,_that.nameLike);case _Failure() when failure != null:
return failure(_that.message,_that.includeDeleted,_that.nameLike);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool includeDeleted,  String? nameLike)  initial,required TResult Function( bool includeDeleted,  String? nameLike)  loading,required TResult Function( List<Employee> employees,  bool includeDeleted,  String? nameLike)  loaded,required TResult Function( String message,  bool includeDeleted,  String? nameLike)  failure,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.includeDeleted,_that.nameLike);case _Loading():
return loading(_that.includeDeleted,_that.nameLike);case _Loaded():
return loaded(_that.employees,_that.includeDeleted,_that.nameLike);case _Failure():
return failure(_that.message,_that.includeDeleted,_that.nameLike);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool includeDeleted,  String? nameLike)?  initial,TResult? Function( bool includeDeleted,  String? nameLike)?  loading,TResult? Function( List<Employee> employees,  bool includeDeleted,  String? nameLike)?  loaded,TResult? Function( String message,  bool includeDeleted,  String? nameLike)?  failure,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.includeDeleted,_that.nameLike);case _Loading() when loading != null:
return loading(_that.includeDeleted,_that.nameLike);case _Loaded() when loaded != null:
return loaded(_that.employees,_that.includeDeleted,_that.nameLike);case _Failure() when failure != null:
return failure(_that.message,_that.includeDeleted,_that.nameLike);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements EmployeesListState {
  const _Initial({this.includeDeleted = false, this.nameLike = null});
  

@override@JsonKey() final  bool includeDeleted;
@override@JsonKey() final  String? nameLike;

/// Create a copy of EmployeesListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.includeDeleted, includeDeleted) || other.includeDeleted == includeDeleted)&&(identical(other.nameLike, nameLike) || other.nameLike == nameLike));
}


@override
int get hashCode {
    return Object.hash(runtimeType,includeDeleted,nameLike);
}

@override
String toString() {
    return 'EmployeesListState.initial(includeDeleted: $includeDeleted, nameLike: $nameLike)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $EmployeesListStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool includeDeleted, String? nameLike
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of EmployeesListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? includeDeleted = null,Object? nameLike = freezed,}) {
  return _then(_Initial(
includeDeleted: null == includeDeleted ? _self.includeDeleted : includeDeleted // ignore: cast_nullable_to_non_nullable
as bool,nameLike: freezed == nameLike ? _self.nameLike : nameLike // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _Loading implements EmployeesListState {
  const _Loading({this.includeDeleted = false, this.nameLike = null});
  

@override@JsonKey() final  bool includeDeleted;
@override@JsonKey() final  String? nameLike;

/// Create a copy of EmployeesListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadingCopyWith<_Loading> get copyWith => __$LoadingCopyWithImpl<_Loading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading&&(identical(other.includeDeleted, includeDeleted) || other.includeDeleted == includeDeleted)&&(identical(other.nameLike, nameLike) || other.nameLike == nameLike));
}


@override
int get hashCode {
    return Object.hash(runtimeType,includeDeleted,nameLike);
}

@override
String toString() {
    return 'EmployeesListState.loading(includeDeleted: $includeDeleted, nameLike: $nameLike)';
}


}

/// @nodoc
abstract mixin class _$LoadingCopyWith<$Res> implements $EmployeesListStateCopyWith<$Res> {
  factory _$LoadingCopyWith(_Loading value, $Res Function(_Loading) _then) = __$LoadingCopyWithImpl;
@override @useResult
$Res call({
 bool includeDeleted, String? nameLike
});




}
/// @nodoc
class __$LoadingCopyWithImpl<$Res>
    implements _$LoadingCopyWith<$Res> {
  __$LoadingCopyWithImpl(this._self, this._then);

  final _Loading _self;
  final $Res Function(_Loading) _then;

/// Create a copy of EmployeesListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? includeDeleted = null,Object? nameLike = freezed,}) {
  return _then(_Loading(
includeDeleted: null == includeDeleted ? _self.includeDeleted : includeDeleted // ignore: cast_nullable_to_non_nullable
as bool,nameLike: freezed == nameLike ? _self.nameLike : nameLike // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _Loaded implements EmployeesListState {
  const _Loaded({required  List<Employee> employees, this.includeDeleted = false, this.nameLike = null}): _employees = employees;
  

 final  List<Employee> _employees;
 List<Employee> get employees {
  if (_employees is EqualUnmodifiableListView) return _employees;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_employees);
}

@override@JsonKey() final  bool includeDeleted;
@override@JsonKey() final  String? nameLike;

/// Create a copy of EmployeesListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&const DeepCollectionEquality().equals(other.employees, _employees)&&(identical(other.includeDeleted, includeDeleted) || other.includeDeleted == includeDeleted)&&(identical(other.nameLike, nameLike) || other.nameLike == nameLike));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_employees),includeDeleted,nameLike);
}

@override
String toString() {
    return 'EmployeesListState.loaded(employees: $employees, includeDeleted: $includeDeleted, nameLike: $nameLike)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $EmployeesListStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@override @useResult
$Res call({
 List<Employee> employees, bool includeDeleted, String? nameLike
});




}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of EmployeesListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employees = null,Object? includeDeleted = null,Object? nameLike = freezed,}) {
  return _then(_Loaded(
employees: null == employees ? _self._employees : employees // ignore: cast_nullable_to_non_nullable
as List<Employee>,includeDeleted: null == includeDeleted ? _self.includeDeleted : includeDeleted // ignore: cast_nullable_to_non_nullable
as bool,nameLike: freezed == nameLike ? _self.nameLike : nameLike // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _Failure implements EmployeesListState {
  const _Failure({required this.message, this.includeDeleted = false, this.nameLike = null});
  

 final  String message;
@override@JsonKey() final  bool includeDeleted;
@override@JsonKey() final  String? nameLike;

/// Create a copy of EmployeesListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailureCopyWith<_Failure> get copyWith => __$FailureCopyWithImpl<_Failure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure&&(identical(other.message, message) || other.message == message)&&(identical(other.includeDeleted, includeDeleted) || other.includeDeleted == includeDeleted)&&(identical(other.nameLike, nameLike) || other.nameLike == nameLike));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,includeDeleted,nameLike);
}

@override
String toString() {
    return 'EmployeesListState.failure(message: $message, includeDeleted: $includeDeleted, nameLike: $nameLike)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res> implements $EmployeesListStateCopyWith<$Res> {
  factory _$FailureCopyWith(_Failure value, $Res Function(_Failure) _then) = __$FailureCopyWithImpl;
@override @useResult
$Res call({
 String message, bool includeDeleted, String? nameLike
});




}
/// @nodoc
class __$FailureCopyWithImpl<$Res>
    implements _$FailureCopyWith<$Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure _self;
  final $Res Function(_Failure) _then;

/// Create a copy of EmployeesListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? includeDeleted = null,Object? nameLike = freezed,}) {
  return _then(_Failure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,includeDeleted: null == includeDeleted ? _self.includeDeleted : includeDeleted // ignore: cast_nullable_to_non_nullable
as bool,nameLike: freezed == nameLike ? _self.nameLike : nameLike // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
