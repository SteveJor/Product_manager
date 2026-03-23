// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'data_error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$DataError {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Object? error) unknown,
    required TResult Function(String? reason) apiError,
    required TResult Function(String? reason) authError,
    required TResult Function() error404,
    required TResult Function() error401,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Object? error)? unknown,
    TResult? Function(String? reason)? apiError,
    TResult? Function(String? reason)? authError,
    TResult? Function()? error404,
    TResult? Function()? error401,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Object? error)? unknown,
    TResult Function(String? reason)? apiError,
    TResult Function(String? reason)? authError,
    TResult Function()? error404,
    TResult Function()? error401,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_unknown value) unknown,
    required TResult Function(_apiError value) apiError,
    required TResult Function(_authError value) authError,
    required TResult Function(_error404 value) error404,
    required TResult Function(_error401 value) error401,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_unknown value)? unknown,
    TResult? Function(_apiError value)? apiError,
    TResult? Function(_authError value)? authError,
    TResult? Function(_error404 value)? error404,
    TResult? Function(_error401 value)? error401,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_unknown value)? unknown,
    TResult Function(_apiError value)? apiError,
    TResult Function(_authError value)? authError,
    TResult Function(_error404 value)? error404,
    TResult Function(_error401 value)? error401,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DataErrorCopyWith<$Res> {
  factory $DataErrorCopyWith(DataError value, $Res Function(DataError) then) =
      _$DataErrorCopyWithImpl<$Res, DataError>;
}

/// @nodoc
class _$DataErrorCopyWithImpl<$Res, $Val extends DataError>
    implements $DataErrorCopyWith<$Res> {
  _$DataErrorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DataError
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$unknownImplCopyWith<$Res> {
  factory _$$unknownImplCopyWith(
    _$unknownImpl value,
    $Res Function(_$unknownImpl) then,
  ) = __$$unknownImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Object? error});
}

/// @nodoc
class __$$unknownImplCopyWithImpl<$Res>
    extends _$DataErrorCopyWithImpl<$Res, _$unknownImpl>
    implements _$$unknownImplCopyWith<$Res> {
  __$$unknownImplCopyWithImpl(
    _$unknownImpl _value,
    $Res Function(_$unknownImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DataError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? error = freezed}) {
    return _then(_$unknownImpl(error: freezed == error ? _value.error : error));
  }
}

/// @nodoc

class _$unknownImpl implements _unknown {
  const _$unknownImpl({this.error});

  @override
  final Object? error;

  @override
  String toString() {
    return 'DataError.unknown(error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$unknownImpl &&
            const DeepCollectionEquality().equals(other.error, error));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(error));

  /// Create a copy of DataError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$unknownImplCopyWith<_$unknownImpl> get copyWith =>
      __$$unknownImplCopyWithImpl<_$unknownImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Object? error) unknown,
    required TResult Function(String? reason) apiError,
    required TResult Function(String? reason) authError,
    required TResult Function() error404,
    required TResult Function() error401,
  }) {
    return unknown(error);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Object? error)? unknown,
    TResult? Function(String? reason)? apiError,
    TResult? Function(String? reason)? authError,
    TResult? Function()? error404,
    TResult? Function()? error401,
  }) {
    return unknown?.call(error);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Object? error)? unknown,
    TResult Function(String? reason)? apiError,
    TResult Function(String? reason)? authError,
    TResult Function()? error404,
    TResult Function()? error401,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(error);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_unknown value) unknown,
    required TResult Function(_apiError value) apiError,
    required TResult Function(_authError value) authError,
    required TResult Function(_error404 value) error404,
    required TResult Function(_error401 value) error401,
  }) {
    return unknown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_unknown value)? unknown,
    TResult? Function(_apiError value)? apiError,
    TResult? Function(_authError value)? authError,
    TResult? Function(_error404 value)? error404,
    TResult? Function(_error401 value)? error401,
  }) {
    return unknown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_unknown value)? unknown,
    TResult Function(_apiError value)? apiError,
    TResult Function(_authError value)? authError,
    TResult Function(_error404 value)? error404,
    TResult Function(_error401 value)? error401,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(this);
    }
    return orElse();
  }
}

abstract class _unknown implements DataError {
  const factory _unknown({final Object? error}) = _$unknownImpl;

  Object? get error;

  /// Create a copy of DataError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$unknownImplCopyWith<_$unknownImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$apiErrorImplCopyWith<$Res> {
  factory _$$apiErrorImplCopyWith(
    _$apiErrorImpl value,
    $Res Function(_$apiErrorImpl) then,
  ) = __$$apiErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? reason});
}

/// @nodoc
class __$$apiErrorImplCopyWithImpl<$Res>
    extends _$DataErrorCopyWithImpl<$Res, _$apiErrorImpl>
    implements _$$apiErrorImplCopyWith<$Res> {
  __$$apiErrorImplCopyWithImpl(
    _$apiErrorImpl _value,
    $Res Function(_$apiErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DataError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? reason = freezed}) {
    return _then(
      _$apiErrorImpl(
        reason: freezed == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$apiErrorImpl implements _apiError {
  const _$apiErrorImpl({this.reason});

  @override
  final String? reason;

  @override
  String toString() {
    return 'DataError.apiError(reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$apiErrorImpl &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, reason);

  /// Create a copy of DataError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$apiErrorImplCopyWith<_$apiErrorImpl> get copyWith =>
      __$$apiErrorImplCopyWithImpl<_$apiErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Object? error) unknown,
    required TResult Function(String? reason) apiError,
    required TResult Function(String? reason) authError,
    required TResult Function() error404,
    required TResult Function() error401,
  }) {
    return apiError(reason);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Object? error)? unknown,
    TResult? Function(String? reason)? apiError,
    TResult? Function(String? reason)? authError,
    TResult? Function()? error404,
    TResult? Function()? error401,
  }) {
    return apiError?.call(reason);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Object? error)? unknown,
    TResult Function(String? reason)? apiError,
    TResult Function(String? reason)? authError,
    TResult Function()? error404,
    TResult Function()? error401,
    required TResult orElse(),
  }) {
    if (apiError != null) {
      return apiError(reason);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_unknown value) unknown,
    required TResult Function(_apiError value) apiError,
    required TResult Function(_authError value) authError,
    required TResult Function(_error404 value) error404,
    required TResult Function(_error401 value) error401,
  }) {
    return apiError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_unknown value)? unknown,
    TResult? Function(_apiError value)? apiError,
    TResult? Function(_authError value)? authError,
    TResult? Function(_error404 value)? error404,
    TResult? Function(_error401 value)? error401,
  }) {
    return apiError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_unknown value)? unknown,
    TResult Function(_apiError value)? apiError,
    TResult Function(_authError value)? authError,
    TResult Function(_error404 value)? error404,
    TResult Function(_error401 value)? error401,
    required TResult orElse(),
  }) {
    if (apiError != null) {
      return apiError(this);
    }
    return orElse();
  }
}

abstract class _apiError implements DataError {
  const factory _apiError({final String? reason}) = _$apiErrorImpl;

  String? get reason;

  /// Create a copy of DataError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$apiErrorImplCopyWith<_$apiErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$authErrorImplCopyWith<$Res> {
  factory _$$authErrorImplCopyWith(
    _$authErrorImpl value,
    $Res Function(_$authErrorImpl) then,
  ) = __$$authErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? reason});
}

/// @nodoc
class __$$authErrorImplCopyWithImpl<$Res>
    extends _$DataErrorCopyWithImpl<$Res, _$authErrorImpl>
    implements _$$authErrorImplCopyWith<$Res> {
  __$$authErrorImplCopyWithImpl(
    _$authErrorImpl _value,
    $Res Function(_$authErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DataError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? reason = freezed}) {
    return _then(
      _$authErrorImpl(
        reason: freezed == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$authErrorImpl implements _authError {
  const _$authErrorImpl({this.reason});

  @override
  final String? reason;

  @override
  String toString() {
    return 'DataError.authError(reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$authErrorImpl &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, reason);

  /// Create a copy of DataError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$authErrorImplCopyWith<_$authErrorImpl> get copyWith =>
      __$$authErrorImplCopyWithImpl<_$authErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Object? error) unknown,
    required TResult Function(String? reason) apiError,
    required TResult Function(String? reason) authError,
    required TResult Function() error404,
    required TResult Function() error401,
  }) {
    return authError(reason);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Object? error)? unknown,
    TResult? Function(String? reason)? apiError,
    TResult? Function(String? reason)? authError,
    TResult? Function()? error404,
    TResult? Function()? error401,
  }) {
    return authError?.call(reason);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Object? error)? unknown,
    TResult Function(String? reason)? apiError,
    TResult Function(String? reason)? authError,
    TResult Function()? error404,
    TResult Function()? error401,
    required TResult orElse(),
  }) {
    if (authError != null) {
      return authError(reason);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_unknown value) unknown,
    required TResult Function(_apiError value) apiError,
    required TResult Function(_authError value) authError,
    required TResult Function(_error404 value) error404,
    required TResult Function(_error401 value) error401,
  }) {
    return authError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_unknown value)? unknown,
    TResult? Function(_apiError value)? apiError,
    TResult? Function(_authError value)? authError,
    TResult? Function(_error404 value)? error404,
    TResult? Function(_error401 value)? error401,
  }) {
    return authError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_unknown value)? unknown,
    TResult Function(_apiError value)? apiError,
    TResult Function(_authError value)? authError,
    TResult Function(_error404 value)? error404,
    TResult Function(_error401 value)? error401,
    required TResult orElse(),
  }) {
    if (authError != null) {
      return authError(this);
    }
    return orElse();
  }
}

abstract class _authError implements DataError {
  const factory _authError({final String? reason}) = _$authErrorImpl;

  String? get reason;

  /// Create a copy of DataError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$authErrorImplCopyWith<_$authErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$error404ImplCopyWith<$Res> {
  factory _$$error404ImplCopyWith(
    _$error404Impl value,
    $Res Function(_$error404Impl) then,
  ) = __$$error404ImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$error404ImplCopyWithImpl<$Res>
    extends _$DataErrorCopyWithImpl<$Res, _$error404Impl>
    implements _$$error404ImplCopyWith<$Res> {
  __$$error404ImplCopyWithImpl(
    _$error404Impl _value,
    $Res Function(_$error404Impl) _then,
  ) : super(_value, _then);

  /// Create a copy of DataError
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$error404Impl implements _error404 {
  const _$error404Impl();

  @override
  String toString() {
    return 'DataError.error404()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$error404Impl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Object? error) unknown,
    required TResult Function(String? reason) apiError,
    required TResult Function(String? reason) authError,
    required TResult Function() error404,
    required TResult Function() error401,
  }) {
    return error404();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Object? error)? unknown,
    TResult? Function(String? reason)? apiError,
    TResult? Function(String? reason)? authError,
    TResult? Function()? error404,
    TResult? Function()? error401,
  }) {
    return error404?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Object? error)? unknown,
    TResult Function(String? reason)? apiError,
    TResult Function(String? reason)? authError,
    TResult Function()? error404,
    TResult Function()? error401,
    required TResult orElse(),
  }) {
    if (error404 != null) {
      return error404();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_unknown value) unknown,
    required TResult Function(_apiError value) apiError,
    required TResult Function(_authError value) authError,
    required TResult Function(_error404 value) error404,
    required TResult Function(_error401 value) error401,
  }) {
    return error404(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_unknown value)? unknown,
    TResult? Function(_apiError value)? apiError,
    TResult? Function(_authError value)? authError,
    TResult? Function(_error404 value)? error404,
    TResult? Function(_error401 value)? error401,
  }) {
    return error404?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_unknown value)? unknown,
    TResult Function(_apiError value)? apiError,
    TResult Function(_authError value)? authError,
    TResult Function(_error404 value)? error404,
    TResult Function(_error401 value)? error401,
    required TResult orElse(),
  }) {
    if (error404 != null) {
      return error404(this);
    }
    return orElse();
  }
}

abstract class _error404 implements DataError {
  const factory _error404() = _$error404Impl;
}

/// @nodoc
abstract class _$$error401ImplCopyWith<$Res> {
  factory _$$error401ImplCopyWith(
    _$error401Impl value,
    $Res Function(_$error401Impl) then,
  ) = __$$error401ImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$error401ImplCopyWithImpl<$Res>
    extends _$DataErrorCopyWithImpl<$Res, _$error401Impl>
    implements _$$error401ImplCopyWith<$Res> {
  __$$error401ImplCopyWithImpl(
    _$error401Impl _value,
    $Res Function(_$error401Impl) _then,
  ) : super(_value, _then);

  /// Create a copy of DataError
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$error401Impl implements _error401 {
  const _$error401Impl();

  @override
  String toString() {
    return 'DataError.error401()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$error401Impl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Object? error) unknown,
    required TResult Function(String? reason) apiError,
    required TResult Function(String? reason) authError,
    required TResult Function() error404,
    required TResult Function() error401,
  }) {
    return error401();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Object? error)? unknown,
    TResult? Function(String? reason)? apiError,
    TResult? Function(String? reason)? authError,
    TResult? Function()? error404,
    TResult? Function()? error401,
  }) {
    return error401?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Object? error)? unknown,
    TResult Function(String? reason)? apiError,
    TResult Function(String? reason)? authError,
    TResult Function()? error404,
    TResult Function()? error401,
    required TResult orElse(),
  }) {
    if (error401 != null) {
      return error401();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_unknown value) unknown,
    required TResult Function(_apiError value) apiError,
    required TResult Function(_authError value) authError,
    required TResult Function(_error404 value) error404,
    required TResult Function(_error401 value) error401,
  }) {
    return error401(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_unknown value)? unknown,
    TResult? Function(_apiError value)? apiError,
    TResult? Function(_authError value)? authError,
    TResult? Function(_error404 value)? error404,
    TResult? Function(_error401 value)? error401,
  }) {
    return error401?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_unknown value)? unknown,
    TResult Function(_apiError value)? apiError,
    TResult Function(_authError value)? authError,
    TResult Function(_error404 value)? error404,
    TResult Function(_error401 value)? error401,
    required TResult orElse(),
  }) {
    if (error401 != null) {
      return error401(this);
    }
    return orElse();
  }
}

abstract class _error401 implements DataError {
  const factory _error401() = _$error401Impl;
}
