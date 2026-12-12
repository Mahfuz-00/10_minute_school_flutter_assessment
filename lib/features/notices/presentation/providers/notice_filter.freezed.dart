// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFilterState {

 NoticesFilter get filter; NoticeCategory? get category;
/// Create a copy of NoticeFilterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFilterStateCopyWith<NoticeFilterState> get copyWith => _$NoticeFilterStateCopyWithImpl<NoticeFilterState>(this as NoticeFilterState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFilterState&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,filter,category);

@override
String toString() {
  return 'NoticeFilterState(filter: $filter, category: $category)';
}


}

/// @nodoc
abstract mixin class $NoticeFilterStateCopyWith<$Res>  {
  factory $NoticeFilterStateCopyWith(NoticeFilterState value, $Res Function(NoticeFilterState) _then) = _$NoticeFilterStateCopyWithImpl;
@useResult
$Res call({
 NoticesFilter filter, NoticeCategory? category
});




}
/// @nodoc
class _$NoticeFilterStateCopyWithImpl<$Res>
    implements $NoticeFilterStateCopyWith<$Res> {
  _$NoticeFilterStateCopyWithImpl(this._self, this._then);

  final NoticeFilterState _self;
  final $Res Function(NoticeFilterState) _then;

/// Create a copy of NoticeFilterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filter = null,Object? category = freezed,}) {
  return _then(_self.copyWith(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticesFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFilterState].
extension NoticeFilterStatePatterns on NoticeFilterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeFilterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeFilterState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeFilterState value)  $default,){
final _that = this;
switch (_that) {
case _NoticeFilterState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeFilterState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeFilterState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NoticesFilter filter,  NoticeCategory? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeFilterState() when $default != null:
return $default(_that.filter,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NoticesFilter filter,  NoticeCategory? category)  $default,) {final _that = this;
switch (_that) {
case _NoticeFilterState():
return $default(_that.filter,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NoticesFilter filter,  NoticeCategory? category)?  $default,) {final _that = this;
switch (_that) {
case _NoticeFilterState() when $default != null:
return $default(_that.filter,_that.category);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeFilterState implements NoticeFilterState {
  const _NoticeFilterState({this.filter = NoticesFilter.all, this.category});
  

@override@JsonKey() final  NoticesFilter filter;
@override final  NoticeCategory? category;

/// Create a copy of NoticeFilterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeFilterStateCopyWith<_NoticeFilterState> get copyWith => __$NoticeFilterStateCopyWithImpl<_NoticeFilterState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeFilterState&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,filter,category);

@override
String toString() {
  return 'NoticeFilterState(filter: $filter, category: $category)';
}


}

/// @nodoc
abstract mixin class _$NoticeFilterStateCopyWith<$Res> implements $NoticeFilterStateCopyWith<$Res> {
  factory _$NoticeFilterStateCopyWith(_NoticeFilterState value, $Res Function(_NoticeFilterState) _then) = __$NoticeFilterStateCopyWithImpl;
@override @useResult
$Res call({
 NoticesFilter filter, NoticeCategory? category
});




}
/// @nodoc
class __$NoticeFilterStateCopyWithImpl<$Res>
    implements _$NoticeFilterStateCopyWith<$Res> {
  __$NoticeFilterStateCopyWithImpl(this._self, this._then);

  final _NoticeFilterState _self;
  final $Res Function(_NoticeFilterState) _then;

/// Create a copy of NoticeFilterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = null,Object? category = freezed,}) {
  return _then(_NoticeFilterState(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticesFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,
  ));
}


}

// dart format on
