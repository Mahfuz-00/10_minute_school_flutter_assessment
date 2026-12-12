// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'debug_flags.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DebugFlagsState {

 bool get failNextLoad; bool get failNextSave; dynamic get returnEmpty;
/// Create a copy of DebugFlagsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebugFlagsStateCopyWith<DebugFlagsState> get copyWith => _$DebugFlagsStateCopyWithImpl<DebugFlagsState>(this as DebugFlagsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebugFlagsState&&(identical(other.failNextLoad, failNextLoad) || other.failNextLoad == failNextLoad)&&(identical(other.failNextSave, failNextSave) || other.failNextSave == failNextSave)&&const DeepCollectionEquality().equals(other.returnEmpty, returnEmpty));
}


@override
int get hashCode => Object.hash(runtimeType,failNextLoad,failNextSave,const DeepCollectionEquality().hash(returnEmpty));

@override
String toString() {
  return 'DebugFlagsState(failNextLoad: $failNextLoad, failNextSave: $failNextSave, returnEmpty: $returnEmpty)';
}


}

/// @nodoc
abstract mixin class $DebugFlagsStateCopyWith<$Res>  {
  factory $DebugFlagsStateCopyWith(DebugFlagsState value, $Res Function(DebugFlagsState) _then) = _$DebugFlagsStateCopyWithImpl;
@useResult
$Res call({
 bool failNextLoad, bool failNextSave, dynamic returnEmpty
});




}
/// @nodoc
class _$DebugFlagsStateCopyWithImpl<$Res>
    implements $DebugFlagsStateCopyWith<$Res> {
  _$DebugFlagsStateCopyWithImpl(this._self, this._then);

  final DebugFlagsState _self;
  final $Res Function(DebugFlagsState) _then;

/// Create a copy of DebugFlagsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failNextLoad = null,Object? failNextSave = null,Object? returnEmpty = freezed,}) {
  return _then(_self.copyWith(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,returnEmpty: freezed == returnEmpty ? _self.returnEmpty : returnEmpty // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [DebugFlagsState].
extension DebugFlagsStatePatterns on DebugFlagsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebugFlagsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebugFlagsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebugFlagsState value)  $default,){
final _that = this;
switch (_that) {
case _DebugFlagsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebugFlagsState value)?  $default,){
final _that = this;
switch (_that) {
case _DebugFlagsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave,  dynamic returnEmpty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebugFlagsState() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave,_that.returnEmpty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave,  dynamic returnEmpty)  $default,) {final _that = this;
switch (_that) {
case _DebugFlagsState():
return $default(_that.failNextLoad,_that.failNextSave,_that.returnEmpty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool failNextLoad,  bool failNextSave,  dynamic returnEmpty)?  $default,) {final _that = this;
switch (_that) {
case _DebugFlagsState() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave,_that.returnEmpty);case _:
  return null;

}
}

}

/// @nodoc


class _DebugFlagsState implements DebugFlagsState {
  const _DebugFlagsState({this.failNextLoad = false, this.failNextSave = false, this.returnEmpty = false});
  

@override@JsonKey() final  bool failNextLoad;
@override@JsonKey() final  bool failNextSave;
@override@JsonKey() final  dynamic returnEmpty;

/// Create a copy of DebugFlagsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugFlagsStateCopyWith<_DebugFlagsState> get copyWith => __$DebugFlagsStateCopyWithImpl<_DebugFlagsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugFlagsState&&(identical(other.failNextLoad, failNextLoad) || other.failNextLoad == failNextLoad)&&(identical(other.failNextSave, failNextSave) || other.failNextSave == failNextSave)&&const DeepCollectionEquality().equals(other.returnEmpty, returnEmpty));
}


@override
int get hashCode => Object.hash(runtimeType,failNextLoad,failNextSave,const DeepCollectionEquality().hash(returnEmpty));

@override
String toString() {
  return 'DebugFlagsState(failNextLoad: $failNextLoad, failNextSave: $failNextSave, returnEmpty: $returnEmpty)';
}


}

/// @nodoc
abstract mixin class _$DebugFlagsStateCopyWith<$Res> implements $DebugFlagsStateCopyWith<$Res> {
  factory _$DebugFlagsStateCopyWith(_DebugFlagsState value, $Res Function(_DebugFlagsState) _then) = __$DebugFlagsStateCopyWithImpl;
@override @useResult
$Res call({
 bool failNextLoad, bool failNextSave, dynamic returnEmpty
});




}
/// @nodoc
class __$DebugFlagsStateCopyWithImpl<$Res>
    implements _$DebugFlagsStateCopyWith<$Res> {
  __$DebugFlagsStateCopyWithImpl(this._self, this._then);

  final _DebugFlagsState _self;
  final $Res Function(_DebugFlagsState) _then;

/// Create a copy of DebugFlagsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failNextLoad = null,Object? failNextSave = null,Object? returnEmpty = freezed,}) {
  return _then(_DebugFlagsState(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,returnEmpty: freezed == returnEmpty ? _self.returnEmpty : returnEmpty // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

// dart format on
