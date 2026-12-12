// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FeedbackMessage {

 String get messageKey; String? get actionLabelKey; void Function()? get onAction;
/// Create a copy of FeedbackMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedbackMessageCopyWith<FeedbackMessage> get copyWith => _$FeedbackMessageCopyWithImpl<FeedbackMessage>(this as FeedbackMessage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedbackMessage&&(identical(other.messageKey, messageKey) || other.messageKey == messageKey)&&(identical(other.actionLabelKey, actionLabelKey) || other.actionLabelKey == actionLabelKey)&&(identical(other.onAction, onAction) || other.onAction == onAction));
}


@override
int get hashCode => Object.hash(runtimeType,messageKey,actionLabelKey,onAction);

@override
String toString() {
  return 'FeedbackMessage(messageKey: $messageKey, actionLabelKey: $actionLabelKey, onAction: $onAction)';
}


}

/// @nodoc
abstract mixin class $FeedbackMessageCopyWith<$Res>  {
  factory $FeedbackMessageCopyWith(FeedbackMessage value, $Res Function(FeedbackMessage) _then) = _$FeedbackMessageCopyWithImpl;
@useResult
$Res call({
 String messageKey, String? actionLabelKey, void Function()? onAction
});




}
/// @nodoc
class _$FeedbackMessageCopyWithImpl<$Res>
    implements $FeedbackMessageCopyWith<$Res> {
  _$FeedbackMessageCopyWithImpl(this._self, this._then);

  final FeedbackMessage _self;
  final $Res Function(FeedbackMessage) _then;

/// Create a copy of FeedbackMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messageKey = null,Object? actionLabelKey = freezed,Object? onAction = freezed,}) {
  return _then(_self.copyWith(
messageKey: null == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String,actionLabelKey: freezed == actionLabelKey ? _self.actionLabelKey : actionLabelKey // ignore: cast_nullable_to_non_nullable
as String?,onAction: freezed == onAction ? _self.onAction : onAction // ignore: cast_nullable_to_non_nullable
as void Function()?,
  ));
}

}


/// Adds pattern-matching-related methods to [FeedbackMessage].
extension FeedbackMessagePatterns on FeedbackMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedbackMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedbackMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedbackMessage value)  $default,){
final _that = this;
switch (_that) {
case _FeedbackMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedbackMessage value)?  $default,){
final _that = this;
switch (_that) {
case _FeedbackMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String messageKey,  String? actionLabelKey,  void Function()? onAction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedbackMessage() when $default != null:
return $default(_that.messageKey,_that.actionLabelKey,_that.onAction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String messageKey,  String? actionLabelKey,  void Function()? onAction)  $default,) {final _that = this;
switch (_that) {
case _FeedbackMessage():
return $default(_that.messageKey,_that.actionLabelKey,_that.onAction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String messageKey,  String? actionLabelKey,  void Function()? onAction)?  $default,) {final _that = this;
switch (_that) {
case _FeedbackMessage() when $default != null:
return $default(_that.messageKey,_that.actionLabelKey,_that.onAction);case _:
  return null;

}
}

}

/// @nodoc


class _FeedbackMessage implements FeedbackMessage {
  const _FeedbackMessage({required this.messageKey, this.actionLabelKey, this.onAction});
  

@override final  String messageKey;
@override final  String? actionLabelKey;
@override final  void Function()? onAction;

/// Create a copy of FeedbackMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedbackMessageCopyWith<_FeedbackMessage> get copyWith => __$FeedbackMessageCopyWithImpl<_FeedbackMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedbackMessage&&(identical(other.messageKey, messageKey) || other.messageKey == messageKey)&&(identical(other.actionLabelKey, actionLabelKey) || other.actionLabelKey == actionLabelKey)&&(identical(other.onAction, onAction) || other.onAction == onAction));
}


@override
int get hashCode => Object.hash(runtimeType,messageKey,actionLabelKey,onAction);

@override
String toString() {
  return 'FeedbackMessage(messageKey: $messageKey, actionLabelKey: $actionLabelKey, onAction: $onAction)';
}


}

/// @nodoc
abstract mixin class _$FeedbackMessageCopyWith<$Res> implements $FeedbackMessageCopyWith<$Res> {
  factory _$FeedbackMessageCopyWith(_FeedbackMessage value, $Res Function(_FeedbackMessage) _then) = __$FeedbackMessageCopyWithImpl;
@override @useResult
$Res call({
 String messageKey, String? actionLabelKey, void Function()? onAction
});




}
/// @nodoc
class __$FeedbackMessageCopyWithImpl<$Res>
    implements _$FeedbackMessageCopyWith<$Res> {
  __$FeedbackMessageCopyWithImpl(this._self, this._then);

  final _FeedbackMessage _self;
  final $Res Function(_FeedbackMessage) _then;

/// Create a copy of FeedbackMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messageKey = null,Object? actionLabelKey = freezed,Object? onAction = freezed,}) {
  return _then(_FeedbackMessage(
messageKey: null == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String,actionLabelKey: freezed == actionLabelKey ? _self.actionLabelKey : actionLabelKey // ignore: cast_nullable_to_non_nullable
as String?,onAction: freezed == onAction ? _self.onAction : onAction // ignore: cast_nullable_to_non_nullable
as void Function()?,
  ));
}


}

/// @nodoc
mixin _$NoticesState {

 List<Notice> get notices; String? get expandedId; Set<String> get pendingIds; bool get isMarkingAll; FeedbackMessage? get feedback;
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesStateCopyWith<NoticesState> get copyWith => _$NoticesStateCopyWithImpl<NoticesState>(this as NoticesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesState&&const DeepCollectionEquality().equals(other.notices, notices)&&(identical(other.expandedId, expandedId) || other.expandedId == expandedId)&&const DeepCollectionEquality().equals(other.pendingIds, pendingIds)&&(identical(other.isMarkingAll, isMarkingAll) || other.isMarkingAll == isMarkingAll)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(notices),expandedId,const DeepCollectionEquality().hash(pendingIds),isMarkingAll,feedback);

@override
String toString() {
  return 'NoticesState(notices: $notices, expandedId: $expandedId, pendingIds: $pendingIds, isMarkingAll: $isMarkingAll, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class $NoticesStateCopyWith<$Res>  {
  factory $NoticesStateCopyWith(NoticesState value, $Res Function(NoticesState) _then) = _$NoticesStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, String? expandedId, Set<String> pendingIds, bool isMarkingAll, FeedbackMessage? feedback
});


$FeedbackMessageCopyWith<$Res>? get feedback;

}
/// @nodoc
class _$NoticesStateCopyWithImpl<$Res>
    implements $NoticesStateCopyWith<$Res> {
  _$NoticesStateCopyWithImpl(this._self, this._then);

  final NoticesState _self;
  final $Res Function(NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? expandedId = freezed,Object? pendingIds = null,Object? isMarkingAll = null,Object? feedback = freezed,}) {
  return _then(_self.copyWith(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,expandedId: freezed == expandedId ? _self.expandedId : expandedId // ignore: cast_nullable_to_non_nullable
as String?,pendingIds: null == pendingIds ? _self.pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as FeedbackMessage?,
  ));
}
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeedbackMessageCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $FeedbackMessageCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesState].
extension NoticesStatePatterns on NoticesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  String? expandedId,  Set<String> pendingIds,  bool isMarkingAll,  FeedbackMessage? feedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.expandedId,_that.pendingIds,_that.isMarkingAll,_that.feedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  String? expandedId,  Set<String> pendingIds,  bool isMarkingAll,  FeedbackMessage? feedback)  $default,) {final _that = this;
switch (_that) {
case _NoticesState():
return $default(_that.notices,_that.expandedId,_that.pendingIds,_that.isMarkingAll,_that.feedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  String? expandedId,  Set<String> pendingIds,  bool isMarkingAll,  FeedbackMessage? feedback)?  $default,) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.expandedId,_that.pendingIds,_that.isMarkingAll,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesState extends NoticesState {
  const _NoticesState({required final  List<Notice> notices, this.expandedId, final  Set<String> pendingIds = const <String>{}, this.isMarkingAll = false, this.feedback}): _notices = notices,_pendingIds = pendingIds,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override final  String? expandedId;
 final  Set<String> _pendingIds;
@override@JsonKey() Set<String> get pendingIds {
  if (_pendingIds is EqualUnmodifiableSetView) return _pendingIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingIds);
}

@override@JsonKey() final  bool isMarkingAll;
@override final  FeedbackMessage? feedback;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesStateCopyWith<_NoticesState> get copyWith => __$NoticesStateCopyWithImpl<_NoticesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesState&&const DeepCollectionEquality().equals(other._notices, _notices)&&(identical(other.expandedId, expandedId) || other.expandedId == expandedId)&&const DeepCollectionEquality().equals(other._pendingIds, _pendingIds)&&(identical(other.isMarkingAll, isMarkingAll) || other.isMarkingAll == isMarkingAll)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),expandedId,const DeepCollectionEquality().hash(_pendingIds),isMarkingAll,feedback);

@override
String toString() {
  return 'NoticesState(notices: $notices, expandedId: $expandedId, pendingIds: $pendingIds, isMarkingAll: $isMarkingAll, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class _$NoticesStateCopyWith<$Res> implements $NoticesStateCopyWith<$Res> {
  factory _$NoticesStateCopyWith(_NoticesState value, $Res Function(_NoticesState) _then) = __$NoticesStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, String? expandedId, Set<String> pendingIds, bool isMarkingAll, FeedbackMessage? feedback
});


@override $FeedbackMessageCopyWith<$Res>? get feedback;

}
/// @nodoc
class __$NoticesStateCopyWithImpl<$Res>
    implements _$NoticesStateCopyWith<$Res> {
  __$NoticesStateCopyWithImpl(this._self, this._then);

  final _NoticesState _self;
  final $Res Function(_NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? expandedId = freezed,Object? pendingIds = null,Object? isMarkingAll = null,Object? feedback = freezed,}) {
  return _then(_NoticesState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,expandedId: freezed == expandedId ? _self.expandedId : expandedId // ignore: cast_nullable_to_non_nullable
as String?,pendingIds: null == pendingIds ? _self._pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as FeedbackMessage?,
  ));
}

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeedbackMessageCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $FeedbackMessageCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}

// dart format on
