// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'client_contact.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ClientContact {

 ClientContactType get type; String get value;
/// Create a copy of ClientContact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientContactCopyWith<ClientContact> get copyWith => _$ClientContactCopyWithImpl<ClientContact>(this as ClientContact, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ClientContact;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientContact&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as ClientContact;
  return Object.hash(runtimeType,_this.type,_this.value);
}

@override
String toString() {
  final _this = this as ClientContact;
  return 'ClientContact(type: ${_this.type}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $ClientContactCopyWith<$Res>  {
  factory $ClientContactCopyWith(ClientContact value, $Res Function(ClientContact) _then) = _$ClientContactCopyWithImpl;
@useResult
$Res call({
 ClientContactType type, String value
});




}
/// @nodoc
class _$ClientContactCopyWithImpl<$Res>
    implements $ClientContactCopyWith<$Res> {
  _$ClientContactCopyWithImpl(this._self, this._then);

  final ClientContact _self;
  final $Res Function(ClientContact) _then;

/// Create a copy of ClientContact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? value = null,}) {
  return _then(ClientContact(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ClientContactType,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientContact].
extension ClientContactPatterns on ClientContact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientContact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientContact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientContact value)  $default,){
final _that = this;
switch (_that) {
case _ClientContact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientContact value)?  $default,){
final _that = this;
switch (_that) {
case _ClientContact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ClientContactType type,  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientContact() when $default != null:
return $default(_that.type,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ClientContactType type,  String value)  $default,) {final _that = this;
switch (_that) {
case _ClientContact():
return $default(_that.type,_that.value);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ClientContactType type,  String value)?  $default,) {final _that = this;
switch (_that) {
case _ClientContact() when $default != null:
return $default(_that.type,_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _ClientContact implements ClientContact {
  const _ClientContact({required this.type, required this.value});
  

@override final  ClientContactType type;
@override final  String value;

/// Create a copy of ClientContact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientContactCopyWith<_ClientContact> get copyWith => __$ClientContactCopyWithImpl<_ClientContact>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientContact&&(identical(other.type, type) || other.type == type)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,value);
}

@override
String toString() {
    return 'ClientContact(type: $type, value: $value)';
}


}

/// @nodoc
abstract mixin class _$ClientContactCopyWith<$Res> implements $ClientContactCopyWith<$Res> {
  factory _$ClientContactCopyWith(_ClientContact value, $Res Function(_ClientContact) _then) = __$ClientContactCopyWithImpl;
@override @useResult
$Res call({
 ClientContactType type, String value
});




}
/// @nodoc
class __$ClientContactCopyWithImpl<$Res>
    implements _$ClientContactCopyWith<$Res> {
  __$ClientContactCopyWithImpl(this._self, this._then);

  final _ClientContact _self;
  final $Res Function(_ClientContact) _then;

/// Create a copy of ClientContact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? value = null,}) {
  return _then(_ClientContact(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ClientContactType,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
