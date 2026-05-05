// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employees_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$EmployeesListEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String? nameLike) refreshed,
    required TResult Function() toggleIncludeDeleted,
    required TResult Function(int employeeId) softDeleted,
    required TResult Function(int employeeId) restored,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String? nameLike)? refreshed,
    TResult? Function()? toggleIncludeDeleted,
    TResult? Function(int employeeId)? softDeleted,
    TResult? Function(int employeeId)? restored,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String? nameLike)? refreshed,
    TResult Function()? toggleIncludeDeleted,
    TResult Function(int employeeId)? softDeleted,
    TResult Function(int employeeId)? restored,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Refreshed value) refreshed,
    required TResult Function(_ToggleIncludeDeleted value) toggleIncludeDeleted,
    required TResult Function(_SoftDeleted value) softDeleted,
    required TResult Function(_Restored value) restored,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Refreshed value)? refreshed,
    TResult? Function(_ToggleIncludeDeleted value)? toggleIncludeDeleted,
    TResult? Function(_SoftDeleted value)? softDeleted,
    TResult? Function(_Restored value)? restored,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Refreshed value)? refreshed,
    TResult Function(_ToggleIncludeDeleted value)? toggleIncludeDeleted,
    TResult Function(_SoftDeleted value)? softDeleted,
    TResult Function(_Restored value)? restored,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeesListEventCopyWith<$Res> {
  factory $EmployeesListEventCopyWith(
          EmployeesListEvent value, $Res Function(EmployeesListEvent) then) =
      _$EmployeesListEventCopyWithImpl<$Res, EmployeesListEvent>;
}

/// @nodoc
class _$EmployeesListEventCopyWithImpl<$Res, $Val extends EmployeesListEvent>
    implements $EmployeesListEventCopyWith<$Res> {
  _$EmployeesListEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployeesListEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
          _$StartedImpl value, $Res Function(_$StartedImpl) then) =
      __$$StartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$EmployeesListEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
      _$StartedImpl _value, $Res Function(_$StartedImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmployeesListEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'EmployeesListEvent.started()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String? nameLike) refreshed,
    required TResult Function() toggleIncludeDeleted,
    required TResult Function(int employeeId) softDeleted,
    required TResult Function(int employeeId) restored,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String? nameLike)? refreshed,
    TResult? Function()? toggleIncludeDeleted,
    TResult? Function(int employeeId)? softDeleted,
    TResult? Function(int employeeId)? restored,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String? nameLike)? refreshed,
    TResult Function()? toggleIncludeDeleted,
    TResult Function(int employeeId)? softDeleted,
    TResult Function(int employeeId)? restored,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Refreshed value) refreshed,
    required TResult Function(_ToggleIncludeDeleted value) toggleIncludeDeleted,
    required TResult Function(_SoftDeleted value) softDeleted,
    required TResult Function(_Restored value) restored,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Refreshed value)? refreshed,
    TResult? Function(_ToggleIncludeDeleted value)? toggleIncludeDeleted,
    TResult? Function(_SoftDeleted value)? softDeleted,
    TResult? Function(_Restored value)? restored,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Refreshed value)? refreshed,
    TResult Function(_ToggleIncludeDeleted value)? toggleIncludeDeleted,
    TResult Function(_SoftDeleted value)? softDeleted,
    TResult Function(_Restored value)? restored,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements EmployeesListEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$RefreshedImplCopyWith<$Res> {
  factory _$$RefreshedImplCopyWith(
          _$RefreshedImpl value, $Res Function(_$RefreshedImpl) then) =
      __$$RefreshedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? nameLike});
}

/// @nodoc
class __$$RefreshedImplCopyWithImpl<$Res>
    extends _$EmployeesListEventCopyWithImpl<$Res, _$RefreshedImpl>
    implements _$$RefreshedImplCopyWith<$Res> {
  __$$RefreshedImplCopyWithImpl(
      _$RefreshedImpl _value, $Res Function(_$RefreshedImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmployeesListEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nameLike = freezed,
  }) {
    return _then(_$RefreshedImpl(
      nameLike: freezed == nameLike
          ? _value.nameLike
          : nameLike // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$RefreshedImpl implements _Refreshed {
  const _$RefreshedImpl({this.nameLike});

  @override
  final String? nameLike;

  @override
  String toString() {
    return 'EmployeesListEvent.refreshed(nameLike: $nameLike)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RefreshedImpl &&
            (identical(other.nameLike, nameLike) ||
                other.nameLike == nameLike));
  }

  @override
  int get hashCode => Object.hash(runtimeType, nameLike);

  /// Create a copy of EmployeesListEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RefreshedImplCopyWith<_$RefreshedImpl> get copyWith =>
      __$$RefreshedImplCopyWithImpl<_$RefreshedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String? nameLike) refreshed,
    required TResult Function() toggleIncludeDeleted,
    required TResult Function(int employeeId) softDeleted,
    required TResult Function(int employeeId) restored,
  }) {
    return refreshed(nameLike);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String? nameLike)? refreshed,
    TResult? Function()? toggleIncludeDeleted,
    TResult? Function(int employeeId)? softDeleted,
    TResult? Function(int employeeId)? restored,
  }) {
    return refreshed?.call(nameLike);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String? nameLike)? refreshed,
    TResult Function()? toggleIncludeDeleted,
    TResult Function(int employeeId)? softDeleted,
    TResult Function(int employeeId)? restored,
    required TResult orElse(),
  }) {
    if (refreshed != null) {
      return refreshed(nameLike);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Refreshed value) refreshed,
    required TResult Function(_ToggleIncludeDeleted value) toggleIncludeDeleted,
    required TResult Function(_SoftDeleted value) softDeleted,
    required TResult Function(_Restored value) restored,
  }) {
    return refreshed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Refreshed value)? refreshed,
    TResult? Function(_ToggleIncludeDeleted value)? toggleIncludeDeleted,
    TResult? Function(_SoftDeleted value)? softDeleted,
    TResult? Function(_Restored value)? restored,
  }) {
    return refreshed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Refreshed value)? refreshed,
    TResult Function(_ToggleIncludeDeleted value)? toggleIncludeDeleted,
    TResult Function(_SoftDeleted value)? softDeleted,
    TResult Function(_Restored value)? restored,
    required TResult orElse(),
  }) {
    if (refreshed != null) {
      return refreshed(this);
    }
    return orElse();
  }
}

abstract class _Refreshed implements EmployeesListEvent {
  const factory _Refreshed({final String? nameLike}) = _$RefreshedImpl;

  String? get nameLike;

  /// Create a copy of EmployeesListEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RefreshedImplCopyWith<_$RefreshedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToggleIncludeDeletedImplCopyWith<$Res> {
  factory _$$ToggleIncludeDeletedImplCopyWith(_$ToggleIncludeDeletedImpl value,
          $Res Function(_$ToggleIncludeDeletedImpl) then) =
      __$$ToggleIncludeDeletedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ToggleIncludeDeletedImplCopyWithImpl<$Res>
    extends _$EmployeesListEventCopyWithImpl<$Res, _$ToggleIncludeDeletedImpl>
    implements _$$ToggleIncludeDeletedImplCopyWith<$Res> {
  __$$ToggleIncludeDeletedImplCopyWithImpl(_$ToggleIncludeDeletedImpl _value,
      $Res Function(_$ToggleIncludeDeletedImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmployeesListEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ToggleIncludeDeletedImpl implements _ToggleIncludeDeleted {
  const _$ToggleIncludeDeletedImpl();

  @override
  String toString() {
    return 'EmployeesListEvent.toggleIncludeDeleted()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToggleIncludeDeletedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String? nameLike) refreshed,
    required TResult Function() toggleIncludeDeleted,
    required TResult Function(int employeeId) softDeleted,
    required TResult Function(int employeeId) restored,
  }) {
    return toggleIncludeDeleted();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String? nameLike)? refreshed,
    TResult? Function()? toggleIncludeDeleted,
    TResult? Function(int employeeId)? softDeleted,
    TResult? Function(int employeeId)? restored,
  }) {
    return toggleIncludeDeleted?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String? nameLike)? refreshed,
    TResult Function()? toggleIncludeDeleted,
    TResult Function(int employeeId)? softDeleted,
    TResult Function(int employeeId)? restored,
    required TResult orElse(),
  }) {
    if (toggleIncludeDeleted != null) {
      return toggleIncludeDeleted();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Refreshed value) refreshed,
    required TResult Function(_ToggleIncludeDeleted value) toggleIncludeDeleted,
    required TResult Function(_SoftDeleted value) softDeleted,
    required TResult Function(_Restored value) restored,
  }) {
    return toggleIncludeDeleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Refreshed value)? refreshed,
    TResult? Function(_ToggleIncludeDeleted value)? toggleIncludeDeleted,
    TResult? Function(_SoftDeleted value)? softDeleted,
    TResult? Function(_Restored value)? restored,
  }) {
    return toggleIncludeDeleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Refreshed value)? refreshed,
    TResult Function(_ToggleIncludeDeleted value)? toggleIncludeDeleted,
    TResult Function(_SoftDeleted value)? softDeleted,
    TResult Function(_Restored value)? restored,
    required TResult orElse(),
  }) {
    if (toggleIncludeDeleted != null) {
      return toggleIncludeDeleted(this);
    }
    return orElse();
  }
}

abstract class _ToggleIncludeDeleted implements EmployeesListEvent {
  const factory _ToggleIncludeDeleted() = _$ToggleIncludeDeletedImpl;
}

/// @nodoc
abstract class _$$SoftDeletedImplCopyWith<$Res> {
  factory _$$SoftDeletedImplCopyWith(
          _$SoftDeletedImpl value, $Res Function(_$SoftDeletedImpl) then) =
      __$$SoftDeletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int employeeId});
}

/// @nodoc
class __$$SoftDeletedImplCopyWithImpl<$Res>
    extends _$EmployeesListEventCopyWithImpl<$Res, _$SoftDeletedImpl>
    implements _$$SoftDeletedImplCopyWith<$Res> {
  __$$SoftDeletedImplCopyWithImpl(
      _$SoftDeletedImpl _value, $Res Function(_$SoftDeletedImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmployeesListEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeId = null,
  }) {
    return _then(_$SoftDeletedImpl(
      employeeId: null == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$SoftDeletedImpl implements _SoftDeleted {
  const _$SoftDeletedImpl({required this.employeeId});

  @override
  final int employeeId;

  @override
  String toString() {
    return 'EmployeesListEvent.softDeleted(employeeId: $employeeId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SoftDeletedImpl &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, employeeId);

  /// Create a copy of EmployeesListEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SoftDeletedImplCopyWith<_$SoftDeletedImpl> get copyWith =>
      __$$SoftDeletedImplCopyWithImpl<_$SoftDeletedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String? nameLike) refreshed,
    required TResult Function() toggleIncludeDeleted,
    required TResult Function(int employeeId) softDeleted,
    required TResult Function(int employeeId) restored,
  }) {
    return softDeleted(employeeId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String? nameLike)? refreshed,
    TResult? Function()? toggleIncludeDeleted,
    TResult? Function(int employeeId)? softDeleted,
    TResult? Function(int employeeId)? restored,
  }) {
    return softDeleted?.call(employeeId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String? nameLike)? refreshed,
    TResult Function()? toggleIncludeDeleted,
    TResult Function(int employeeId)? softDeleted,
    TResult Function(int employeeId)? restored,
    required TResult orElse(),
  }) {
    if (softDeleted != null) {
      return softDeleted(employeeId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Refreshed value) refreshed,
    required TResult Function(_ToggleIncludeDeleted value) toggleIncludeDeleted,
    required TResult Function(_SoftDeleted value) softDeleted,
    required TResult Function(_Restored value) restored,
  }) {
    return softDeleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Refreshed value)? refreshed,
    TResult? Function(_ToggleIncludeDeleted value)? toggleIncludeDeleted,
    TResult? Function(_SoftDeleted value)? softDeleted,
    TResult? Function(_Restored value)? restored,
  }) {
    return softDeleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Refreshed value)? refreshed,
    TResult Function(_ToggleIncludeDeleted value)? toggleIncludeDeleted,
    TResult Function(_SoftDeleted value)? softDeleted,
    TResult Function(_Restored value)? restored,
    required TResult orElse(),
  }) {
    if (softDeleted != null) {
      return softDeleted(this);
    }
    return orElse();
  }
}

abstract class _SoftDeleted implements EmployeesListEvent {
  const factory _SoftDeleted({required final int employeeId}) =
      _$SoftDeletedImpl;

  int get employeeId;

  /// Create a copy of EmployeesListEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SoftDeletedImplCopyWith<_$SoftDeletedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RestoredImplCopyWith<$Res> {
  factory _$$RestoredImplCopyWith(
          _$RestoredImpl value, $Res Function(_$RestoredImpl) then) =
      __$$RestoredImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int employeeId});
}

/// @nodoc
class __$$RestoredImplCopyWithImpl<$Res>
    extends _$EmployeesListEventCopyWithImpl<$Res, _$RestoredImpl>
    implements _$$RestoredImplCopyWith<$Res> {
  __$$RestoredImplCopyWithImpl(
      _$RestoredImpl _value, $Res Function(_$RestoredImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmployeesListEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeId = null,
  }) {
    return _then(_$RestoredImpl(
      employeeId: null == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$RestoredImpl implements _Restored {
  const _$RestoredImpl({required this.employeeId});

  @override
  final int employeeId;

  @override
  String toString() {
    return 'EmployeesListEvent.restored(employeeId: $employeeId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RestoredImpl &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, employeeId);

  /// Create a copy of EmployeesListEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RestoredImplCopyWith<_$RestoredImpl> get copyWith =>
      __$$RestoredImplCopyWithImpl<_$RestoredImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String? nameLike) refreshed,
    required TResult Function() toggleIncludeDeleted,
    required TResult Function(int employeeId) softDeleted,
    required TResult Function(int employeeId) restored,
  }) {
    return restored(employeeId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String? nameLike)? refreshed,
    TResult? Function()? toggleIncludeDeleted,
    TResult? Function(int employeeId)? softDeleted,
    TResult? Function(int employeeId)? restored,
  }) {
    return restored?.call(employeeId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String? nameLike)? refreshed,
    TResult Function()? toggleIncludeDeleted,
    TResult Function(int employeeId)? softDeleted,
    TResult Function(int employeeId)? restored,
    required TResult orElse(),
  }) {
    if (restored != null) {
      return restored(employeeId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Refreshed value) refreshed,
    required TResult Function(_ToggleIncludeDeleted value) toggleIncludeDeleted,
    required TResult Function(_SoftDeleted value) softDeleted,
    required TResult Function(_Restored value) restored,
  }) {
    return restored(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Refreshed value)? refreshed,
    TResult? Function(_ToggleIncludeDeleted value)? toggleIncludeDeleted,
    TResult? Function(_SoftDeleted value)? softDeleted,
    TResult? Function(_Restored value)? restored,
  }) {
    return restored?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Refreshed value)? refreshed,
    TResult Function(_ToggleIncludeDeleted value)? toggleIncludeDeleted,
    TResult Function(_SoftDeleted value)? softDeleted,
    TResult Function(_Restored value)? restored,
    required TResult orElse(),
  }) {
    if (restored != null) {
      return restored(this);
    }
    return orElse();
  }
}

abstract class _Restored implements EmployeesListEvent {
  const factory _Restored({required final int employeeId}) = _$RestoredImpl;

  int get employeeId;

  /// Create a copy of EmployeesListEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RestoredImplCopyWith<_$RestoredImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$EmployeesListState {
  bool get includeDeleted => throw _privateConstructorUsedError;
  String? get nameLike => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool includeDeleted, String? nameLike) initial,
    required TResult Function(bool includeDeleted, String? nameLike) loading,
    required TResult Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)
        loaded,
    required TResult Function(
            String message, bool includeDeleted, String? nameLike)
        failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool includeDeleted, String? nameLike)? initial,
    TResult? Function(bool includeDeleted, String? nameLike)? loading,
    TResult? Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)?
        loaded,
    TResult? Function(String message, bool includeDeleted, String? nameLike)?
        failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool includeDeleted, String? nameLike)? initial,
    TResult Function(bool includeDeleted, String? nameLike)? loading,
    TResult Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)?
        loaded,
    TResult Function(String message, bool includeDeleted, String? nameLike)?
        failure,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Failure value) failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Failure value)? failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Failure value)? failure,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmployeesListStateCopyWith<EmployeesListState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeesListStateCopyWith<$Res> {
  factory $EmployeesListStateCopyWith(
          EmployeesListState value, $Res Function(EmployeesListState) then) =
      _$EmployeesListStateCopyWithImpl<$Res, EmployeesListState>;
  @useResult
  $Res call({bool includeDeleted, String? nameLike});
}

/// @nodoc
class _$EmployeesListStateCopyWithImpl<$Res, $Val extends EmployeesListState>
    implements $EmployeesListStateCopyWith<$Res> {
  _$EmployeesListStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? includeDeleted = null,
    Object? nameLike = freezed,
  }) {
    return _then(_value.copyWith(
      includeDeleted: null == includeDeleted
          ? _value.includeDeleted
          : includeDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      nameLike: freezed == nameLike
          ? _value.nameLike
          : nameLike // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res>
    implements $EmployeesListStateCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool includeDeleted, String? nameLike});
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$EmployeesListStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? includeDeleted = null,
    Object? nameLike = freezed,
  }) {
    return _then(_$InitialImpl(
      includeDeleted: null == includeDeleted
          ? _value.includeDeleted
          : includeDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      nameLike: freezed == nameLike
          ? _value.nameLike
          : nameLike // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl({this.includeDeleted = false, this.nameLike = null});

  @override
  @JsonKey()
  final bool includeDeleted;
  @override
  @JsonKey()
  final String? nameLike;

  @override
  String toString() {
    return 'EmployeesListState.initial(includeDeleted: $includeDeleted, nameLike: $nameLike)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitialImpl &&
            (identical(other.includeDeleted, includeDeleted) ||
                other.includeDeleted == includeDeleted) &&
            (identical(other.nameLike, nameLike) ||
                other.nameLike == nameLike));
  }

  @override
  int get hashCode => Object.hash(runtimeType, includeDeleted, nameLike);

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitialImplCopyWith<_$InitialImpl> get copyWith =>
      __$$InitialImplCopyWithImpl<_$InitialImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool includeDeleted, String? nameLike) initial,
    required TResult Function(bool includeDeleted, String? nameLike) loading,
    required TResult Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)
        loaded,
    required TResult Function(
            String message, bool includeDeleted, String? nameLike)
        failure,
  }) {
    return initial(includeDeleted, nameLike);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool includeDeleted, String? nameLike)? initial,
    TResult? Function(bool includeDeleted, String? nameLike)? loading,
    TResult? Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)?
        loaded,
    TResult? Function(String message, bool includeDeleted, String? nameLike)?
        failure,
  }) {
    return initial?.call(includeDeleted, nameLike);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool includeDeleted, String? nameLike)? initial,
    TResult Function(bool includeDeleted, String? nameLike)? loading,
    TResult Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)?
        loaded,
    TResult Function(String message, bool includeDeleted, String? nameLike)?
        failure,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(includeDeleted, nameLike);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Failure value) failure,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Failure value)? failure,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Failure value)? failure,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements EmployeesListState {
  const factory _Initial({final bool includeDeleted, final String? nameLike}) =
      _$InitialImpl;

  @override
  bool get includeDeleted;
  @override
  String? get nameLike;

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitialImplCopyWith<_$InitialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $EmployeesListStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool includeDeleted, String? nameLike});
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$EmployeesListStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? includeDeleted = null,
    Object? nameLike = freezed,
  }) {
    return _then(_$LoadingImpl(
      includeDeleted: null == includeDeleted
          ? _value.includeDeleted
          : includeDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      nameLike: freezed == nameLike
          ? _value.nameLike
          : nameLike // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl({this.includeDeleted = false, this.nameLike = null});

  @override
  @JsonKey()
  final bool includeDeleted;
  @override
  @JsonKey()
  final String? nameLike;

  @override
  String toString() {
    return 'EmployeesListState.loading(includeDeleted: $includeDeleted, nameLike: $nameLike)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.includeDeleted, includeDeleted) ||
                other.includeDeleted == includeDeleted) &&
            (identical(other.nameLike, nameLike) ||
                other.nameLike == nameLike));
  }

  @override
  int get hashCode => Object.hash(runtimeType, includeDeleted, nameLike);

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool includeDeleted, String? nameLike) initial,
    required TResult Function(bool includeDeleted, String? nameLike) loading,
    required TResult Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)
        loaded,
    required TResult Function(
            String message, bool includeDeleted, String? nameLike)
        failure,
  }) {
    return loading(includeDeleted, nameLike);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool includeDeleted, String? nameLike)? initial,
    TResult? Function(bool includeDeleted, String? nameLike)? loading,
    TResult? Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)?
        loaded,
    TResult? Function(String message, bool includeDeleted, String? nameLike)?
        failure,
  }) {
    return loading?.call(includeDeleted, nameLike);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool includeDeleted, String? nameLike)? initial,
    TResult Function(bool includeDeleted, String? nameLike)? loading,
    TResult Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)?
        loaded,
    TResult Function(String message, bool includeDeleted, String? nameLike)?
        failure,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(includeDeleted, nameLike);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Failure value) failure,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Failure value)? failure,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Failure value)? failure,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements EmployeesListState {
  const factory _Loading({final bool includeDeleted, final String? nameLike}) =
      _$LoadingImpl;

  @override
  bool get includeDeleted;
  @override
  String? get nameLike;

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadedImplCopyWith<$Res>
    implements $EmployeesListStateCopyWith<$Res> {
  factory _$$LoadedImplCopyWith(
          _$LoadedImpl value, $Res Function(_$LoadedImpl) then) =
      __$$LoadedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Employee> employees, bool includeDeleted, String? nameLike});
}

/// @nodoc
class __$$LoadedImplCopyWithImpl<$Res>
    extends _$EmployeesListStateCopyWithImpl<$Res, _$LoadedImpl>
    implements _$$LoadedImplCopyWith<$Res> {
  __$$LoadedImplCopyWithImpl(
      _$LoadedImpl _value, $Res Function(_$LoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employees = null,
    Object? includeDeleted = null,
    Object? nameLike = freezed,
  }) {
    return _then(_$LoadedImpl(
      employees: null == employees
          ? _value._employees
          : employees // ignore: cast_nullable_to_non_nullable
              as List<Employee>,
      includeDeleted: null == includeDeleted
          ? _value.includeDeleted
          : includeDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      nameLike: freezed == nameLike
          ? _value.nameLike
          : nameLike // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$LoadedImpl implements _Loaded {
  const _$LoadedImpl(
      {required final List<Employee> employees,
      this.includeDeleted = false,
      this.nameLike = null})
      : _employees = employees;

  final List<Employee> _employees;
  @override
  List<Employee> get employees {
    if (_employees is EqualUnmodifiableListView) return _employees;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_employees);
  }

  @override
  @JsonKey()
  final bool includeDeleted;
  @override
  @JsonKey()
  final String? nameLike;

  @override
  String toString() {
    return 'EmployeesListState.loaded(employees: $employees, includeDeleted: $includeDeleted, nameLike: $nameLike)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadedImpl &&
            const DeepCollectionEquality()
                .equals(other._employees, _employees) &&
            (identical(other.includeDeleted, includeDeleted) ||
                other.includeDeleted == includeDeleted) &&
            (identical(other.nameLike, nameLike) ||
                other.nameLike == nameLike));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_employees),
      includeDeleted,
      nameLike);

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      __$$LoadedImplCopyWithImpl<_$LoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool includeDeleted, String? nameLike) initial,
    required TResult Function(bool includeDeleted, String? nameLike) loading,
    required TResult Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)
        loaded,
    required TResult Function(
            String message, bool includeDeleted, String? nameLike)
        failure,
  }) {
    return loaded(employees, includeDeleted, nameLike);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool includeDeleted, String? nameLike)? initial,
    TResult? Function(bool includeDeleted, String? nameLike)? loading,
    TResult? Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)?
        loaded,
    TResult? Function(String message, bool includeDeleted, String? nameLike)?
        failure,
  }) {
    return loaded?.call(employees, includeDeleted, nameLike);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool includeDeleted, String? nameLike)? initial,
    TResult Function(bool includeDeleted, String? nameLike)? loading,
    TResult Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)?
        loaded,
    TResult Function(String message, bool includeDeleted, String? nameLike)?
        failure,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(employees, includeDeleted, nameLike);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Failure value) failure,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Failure value)? failure,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Failure value)? failure,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class _Loaded implements EmployeesListState {
  const factory _Loaded(
      {required final List<Employee> employees,
      final bool includeDeleted,
      final String? nameLike}) = _$LoadedImpl;

  List<Employee> get employees;
  @override
  bool get includeDeleted;
  @override
  String? get nameLike;

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailureImplCopyWith<$Res>
    implements $EmployeesListStateCopyWith<$Res> {
  factory _$$FailureImplCopyWith(
          _$FailureImpl value, $Res Function(_$FailureImpl) then) =
      __$$FailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, bool includeDeleted, String? nameLike});
}

/// @nodoc
class __$$FailureImplCopyWithImpl<$Res>
    extends _$EmployeesListStateCopyWithImpl<$Res, _$FailureImpl>
    implements _$$FailureImplCopyWith<$Res> {
  __$$FailureImplCopyWithImpl(
      _$FailureImpl _value, $Res Function(_$FailureImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? includeDeleted = null,
    Object? nameLike = freezed,
  }) {
    return _then(_$FailureImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      includeDeleted: null == includeDeleted
          ? _value.includeDeleted
          : includeDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      nameLike: freezed == nameLike
          ? _value.nameLike
          : nameLike // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$FailureImpl implements _Failure {
  const _$FailureImpl(
      {required this.message,
      this.includeDeleted = false,
      this.nameLike = null});

  @override
  final String message;
  @override
  @JsonKey()
  final bool includeDeleted;
  @override
  @JsonKey()
  final String? nameLike;

  @override
  String toString() {
    return 'EmployeesListState.failure(message: $message, includeDeleted: $includeDeleted, nameLike: $nameLike)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.includeDeleted, includeDeleted) ||
                other.includeDeleted == includeDeleted) &&
            (identical(other.nameLike, nameLike) ||
                other.nameLike == nameLike));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, message, includeDeleted, nameLike);

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FailureImplCopyWith<_$FailureImpl> get copyWith =>
      __$$FailureImplCopyWithImpl<_$FailureImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool includeDeleted, String? nameLike) initial,
    required TResult Function(bool includeDeleted, String? nameLike) loading,
    required TResult Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)
        loaded,
    required TResult Function(
            String message, bool includeDeleted, String? nameLike)
        failure,
  }) {
    return failure(message, includeDeleted, nameLike);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool includeDeleted, String? nameLike)? initial,
    TResult? Function(bool includeDeleted, String? nameLike)? loading,
    TResult? Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)?
        loaded,
    TResult? Function(String message, bool includeDeleted, String? nameLike)?
        failure,
  }) {
    return failure?.call(message, includeDeleted, nameLike);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool includeDeleted, String? nameLike)? initial,
    TResult Function(bool includeDeleted, String? nameLike)? loading,
    TResult Function(
            List<Employee> employees, bool includeDeleted, String? nameLike)?
        loaded,
    TResult Function(String message, bool includeDeleted, String? nameLike)?
        failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(message, includeDeleted, nameLike);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Failure value) failure,
  }) {
    return failure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Failure value)? failure,
  }) {
    return failure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Failure value)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(this);
    }
    return orElse();
  }
}

abstract class _Failure implements EmployeesListState {
  const factory _Failure(
      {required final String message,
      final bool includeDeleted,
      final String? nameLike}) = _$FailureImpl;

  String get message;
  @override
  bool get includeDeleted;
  @override
  String? get nameLike;

  /// Create a copy of EmployeesListState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FailureImplCopyWith<_$FailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
