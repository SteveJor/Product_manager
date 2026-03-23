// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'data_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DataState<T,Y> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DataState<T, Y>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DataState<$T, $Y>()';
}


}

/// @nodoc
class $DataStateCopyWith<T,Y,$Res>  {
$DataStateCopyWith(DataState<T, Y> _, $Res Function(DataState<T, Y>) __);
}


/// Adds pattern-matching-related methods to [DataState].
extension DataStatePatterns<T,Y> on DataState<T, Y> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Idle<T, Y> value)?  idle,TResult Function( _Loading<T, Y> value)?  loading,TResult Function( _Success<T, Y> value)?  success,TResult Function( _Failure<T, Y> value)?  failure,TResult Function( _Error404<T, Y> value)?  error404,TResult Function( _Error401<T, Y> value)?  error401,TResult Function( _AuthExpired<T, Y> value)?  authExpired,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Failure() when failure != null:
return failure(_that);case _Error404() when error404 != null:
return error404(_that);case _Error401() when error401 != null:
return error401(_that);case _AuthExpired() when authExpired != null:
return authExpired(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Idle<T, Y> value)  idle,required TResult Function( _Loading<T, Y> value)  loading,required TResult Function( _Success<T, Y> value)  success,required TResult Function( _Failure<T, Y> value)  failure,required TResult Function( _Error404<T, Y> value)  error404,required TResult Function( _Error401<T, Y> value)  error401,required TResult Function( _AuthExpired<T, Y> value)  authExpired,}){
final _that = this;
switch (_that) {
case _Idle():
return idle(_that);case _Loading():
return loading(_that);case _Success():
return success(_that);case _Failure():
return failure(_that);case _Error404():
return error404(_that);case _Error401():
return error401(_that);case _AuthExpired():
return authExpired(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Idle<T, Y> value)?  idle,TResult? Function( _Loading<T, Y> value)?  loading,TResult? Function( _Success<T, Y> value)?  success,TResult? Function( _Failure<T, Y> value)?  failure,TResult? Function( _Error404<T, Y> value)?  error404,TResult? Function( _Error401<T, Y> value)?  error401,TResult? Function( _AuthExpired<T, Y> value)?  authExpired,}){
final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Failure() when failure != null:
return failure(_that);case _Error404() when error404 != null:
return error404(_that);case _Error401() when error401 != null:
return error401(_that);case _AuthExpired() when authExpired != null:
return authExpired(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  loading,TResult Function( T data)?  success,TResult Function( Y reason)?  failure,TResult Function()?  error404,TResult Function()?  error401,TResult Function()?  authExpired,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.data);case _Failure() when failure != null:
return failure(_that.reason);case _Error404() when error404 != null:
return error404();case _Error401() when error401 != null:
return error401();case _AuthExpired() when authExpired != null:
return authExpired();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  loading,required TResult Function( T data)  success,required TResult Function( Y reason)  failure,required TResult Function()  error404,required TResult Function()  error401,required TResult Function()  authExpired,}) {final _that = this;
switch (_that) {
case _Idle():
return idle();case _Loading():
return loading();case _Success():
return success(_that.data);case _Failure():
return failure(_that.reason);case _Error404():
return error404();case _Error401():
return error401();case _AuthExpired():
return authExpired();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  loading,TResult? Function( T data)?  success,TResult? Function( Y reason)?  failure,TResult? Function()?  error404,TResult? Function()?  error401,TResult? Function()?  authExpired,}) {final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.data);case _Failure() when failure != null:
return failure(_that.reason);case _Error404() when error404 != null:
return error404();case _Error401() when error401 != null:
return error401();case _AuthExpired() when authExpired != null:
return authExpired();case _:
  return null;

}
}

}

/// @nodoc


class _Idle<T,Y> implements DataState<T, Y> {
  const _Idle();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Idle<T, Y>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DataState<$T, $Y>.idle()';
}


}




/// @nodoc


class _Loading<T,Y> implements DataState<T, Y> {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading<T, Y>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DataState<$T, $Y>.loading()';
}


}




/// @nodoc


class _Success<T,Y> implements DataState<T, Y> {
  const _Success({required this.data});
  

 final  T data;

/// Create a copy of DataState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<T, Y, _Success<T, Y>> get copyWith => __$SuccessCopyWithImpl<T, Y, _Success<T, Y>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success<T, Y>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'DataState<$T, $Y>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<T,Y,$Res> implements $DataStateCopyWith<T, Y, $Res> {
  factory _$SuccessCopyWith(_Success<T, Y> value, $Res Function(_Success<T, Y>) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class __$SuccessCopyWithImpl<T,Y,$Res>
    implements _$SuccessCopyWith<T, Y, $Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success<T, Y> _self;
  final $Res Function(_Success<T, Y>) _then;

/// Create a copy of DataState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(_Success<T, Y>(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class _Failure<T,Y> implements DataState<T, Y> {
  const _Failure({required this.reason});
  

 final  Y reason;

/// Create a copy of DataState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailureCopyWith<T, Y, _Failure<T, Y>> get copyWith => __$FailureCopyWithImpl<T, Y, _Failure<T, Y>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure<T, Y>&&const DeepCollectionEquality().equals(other.reason, reason));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(reason));

@override
String toString() {
  return 'DataState<$T, $Y>.failure(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<T,Y,$Res> implements $DataStateCopyWith<T, Y, $Res> {
  factory _$FailureCopyWith(_Failure<T, Y> value, $Res Function(_Failure<T, Y>) _then) = __$FailureCopyWithImpl;
@useResult
$Res call({
 Y reason
});




}
/// @nodoc
class __$FailureCopyWithImpl<T,Y,$Res>
    implements _$FailureCopyWith<T, Y, $Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure<T, Y> _self;
  final $Res Function(_Failure<T, Y>) _then;

/// Create a copy of DataState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = freezed,}) {
  return _then(_Failure<T, Y>(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as Y,
  ));
}


}

/// @nodoc


class _Error404<T,Y> implements DataState<T, Y> {
  const _Error404();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error404<T, Y>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DataState<$T, $Y>.error404()';
}


}




/// @nodoc


class _Error401<T,Y> implements DataState<T, Y> {
  const _Error401();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error401<T, Y>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DataState<$T, $Y>.error401()';
}


}




/// @nodoc


class _AuthExpired<T,Y> implements DataState<T, Y> {
  const _AuthExpired();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthExpired<T, Y>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DataState<$T, $Y>.authExpired()';
}


}




// dart format on
