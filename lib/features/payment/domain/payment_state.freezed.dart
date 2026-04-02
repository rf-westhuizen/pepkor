// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PaymentState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(String action) processing,
    required TResult Function(
            String message, String? tranNr, Map<String, dynamic>? raw)
        success,
    required TResult Function(String message, Map<String, dynamic>? raw)
        failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(String action)? processing,
    TResult? Function(
            String message, String? tranNr, Map<String, dynamic>? raw)?
        success,
    TResult? Function(String message, Map<String, dynamic>? raw)? failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(String action)? processing,
    TResult Function(String message, String? tranNr, Map<String, dynamic>? raw)?
        success,
    TResult Function(String message, Map<String, dynamic>? raw)? failure,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PaymentStateIdle value) idle,
    required TResult Function(PaymentStateProcessing value) processing,
    required TResult Function(PaymentStateSuccess value) success,
    required TResult Function(PaymentStateFailure value) failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PaymentStateIdle value)? idle,
    TResult? Function(PaymentStateProcessing value)? processing,
    TResult? Function(PaymentStateSuccess value)? success,
    TResult? Function(PaymentStateFailure value)? failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PaymentStateIdle value)? idle,
    TResult Function(PaymentStateProcessing value)? processing,
    TResult Function(PaymentStateSuccess value)? success,
    TResult Function(PaymentStateFailure value)? failure,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentStateCopyWith<$Res> {
  factory $PaymentStateCopyWith(
          PaymentState value, $Res Function(PaymentState) then) =
      _$PaymentStateCopyWithImpl<$Res, PaymentState>;
}

/// @nodoc
class _$PaymentStateCopyWithImpl<$Res, $Val extends PaymentState>
    implements $PaymentStateCopyWith<$Res> {
  _$PaymentStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$PaymentStateIdleImplCopyWith<$Res> {
  factory _$$PaymentStateIdleImplCopyWith(_$PaymentStateIdleImpl value,
          $Res Function(_$PaymentStateIdleImpl) then) =
      __$$PaymentStateIdleImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PaymentStateIdleImplCopyWithImpl<$Res>
    extends _$PaymentStateCopyWithImpl<$Res, _$PaymentStateIdleImpl>
    implements _$$PaymentStateIdleImplCopyWith<$Res> {
  __$$PaymentStateIdleImplCopyWithImpl(_$PaymentStateIdleImpl _value,
      $Res Function(_$PaymentStateIdleImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$PaymentStateIdleImpl implements PaymentStateIdle {
  const _$PaymentStateIdleImpl();

  @override
  String toString() {
    return 'PaymentState.idle()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$PaymentStateIdleImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(String action) processing,
    required TResult Function(
            String message, String? tranNr, Map<String, dynamic>? raw)
        success,
    required TResult Function(String message, Map<String, dynamic>? raw)
        failure,
  }) {
    return idle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(String action)? processing,
    TResult? Function(
            String message, String? tranNr, Map<String, dynamic>? raw)?
        success,
    TResult? Function(String message, Map<String, dynamic>? raw)? failure,
  }) {
    return idle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(String action)? processing,
    TResult Function(String message, String? tranNr, Map<String, dynamic>? raw)?
        success,
    TResult Function(String message, Map<String, dynamic>? raw)? failure,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PaymentStateIdle value) idle,
    required TResult Function(PaymentStateProcessing value) processing,
    required TResult Function(PaymentStateSuccess value) success,
    required TResult Function(PaymentStateFailure value) failure,
  }) {
    return idle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PaymentStateIdle value)? idle,
    TResult? Function(PaymentStateProcessing value)? processing,
    TResult? Function(PaymentStateSuccess value)? success,
    TResult? Function(PaymentStateFailure value)? failure,
  }) {
    return idle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PaymentStateIdle value)? idle,
    TResult Function(PaymentStateProcessing value)? processing,
    TResult Function(PaymentStateSuccess value)? success,
    TResult Function(PaymentStateFailure value)? failure,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle(this);
    }
    return orElse();
  }
}

abstract class PaymentStateIdle implements PaymentState {
  const factory PaymentStateIdle() = _$PaymentStateIdleImpl;
}

/// @nodoc
abstract class _$$PaymentStateProcessingImplCopyWith<$Res> {
  factory _$$PaymentStateProcessingImplCopyWith(
          _$PaymentStateProcessingImpl value,
          $Res Function(_$PaymentStateProcessingImpl) then) =
      __$$PaymentStateProcessingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String action});
}

/// @nodoc
class __$$PaymentStateProcessingImplCopyWithImpl<$Res>
    extends _$PaymentStateCopyWithImpl<$Res, _$PaymentStateProcessingImpl>
    implements _$$PaymentStateProcessingImplCopyWith<$Res> {
  __$$PaymentStateProcessingImplCopyWithImpl(
      _$PaymentStateProcessingImpl _value,
      $Res Function(_$PaymentStateProcessingImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? action = null,
  }) {
    return _then(_$PaymentStateProcessingImpl(
      action: null == action
          ? _value.action
          : action // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$PaymentStateProcessingImpl implements PaymentStateProcessing {
  const _$PaymentStateProcessingImpl({required this.action});

  @override
  final String action;

  @override
  String toString() {
    return 'PaymentState.processing(action: $action)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentStateProcessingImpl &&
            (identical(other.action, action) || other.action == action));
  }

  @override
  int get hashCode => Object.hash(runtimeType, action);

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentStateProcessingImplCopyWith<_$PaymentStateProcessingImpl>
      get copyWith => __$$PaymentStateProcessingImplCopyWithImpl<
          _$PaymentStateProcessingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(String action) processing,
    required TResult Function(
            String message, String? tranNr, Map<String, dynamic>? raw)
        success,
    required TResult Function(String message, Map<String, dynamic>? raw)
        failure,
  }) {
    return processing(action);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(String action)? processing,
    TResult? Function(
            String message, String? tranNr, Map<String, dynamic>? raw)?
        success,
    TResult? Function(String message, Map<String, dynamic>? raw)? failure,
  }) {
    return processing?.call(action);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(String action)? processing,
    TResult Function(String message, String? tranNr, Map<String, dynamic>? raw)?
        success,
    TResult Function(String message, Map<String, dynamic>? raw)? failure,
    required TResult orElse(),
  }) {
    if (processing != null) {
      return processing(action);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PaymentStateIdle value) idle,
    required TResult Function(PaymentStateProcessing value) processing,
    required TResult Function(PaymentStateSuccess value) success,
    required TResult Function(PaymentStateFailure value) failure,
  }) {
    return processing(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PaymentStateIdle value)? idle,
    TResult? Function(PaymentStateProcessing value)? processing,
    TResult? Function(PaymentStateSuccess value)? success,
    TResult? Function(PaymentStateFailure value)? failure,
  }) {
    return processing?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PaymentStateIdle value)? idle,
    TResult Function(PaymentStateProcessing value)? processing,
    TResult Function(PaymentStateSuccess value)? success,
    TResult Function(PaymentStateFailure value)? failure,
    required TResult orElse(),
  }) {
    if (processing != null) {
      return processing(this);
    }
    return orElse();
  }
}

abstract class PaymentStateProcessing implements PaymentState {
  const factory PaymentStateProcessing({required final String action}) =
      _$PaymentStateProcessingImpl;

  String get action;

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentStateProcessingImplCopyWith<_$PaymentStateProcessingImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PaymentStateSuccessImplCopyWith<$Res> {
  factory _$$PaymentStateSuccessImplCopyWith(_$PaymentStateSuccessImpl value,
          $Res Function(_$PaymentStateSuccessImpl) then) =
      __$$PaymentStateSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message, String? tranNr, Map<String, dynamic>? raw});
}

/// @nodoc
class __$$PaymentStateSuccessImplCopyWithImpl<$Res>
    extends _$PaymentStateCopyWithImpl<$Res, _$PaymentStateSuccessImpl>
    implements _$$PaymentStateSuccessImplCopyWith<$Res> {
  __$$PaymentStateSuccessImplCopyWithImpl(_$PaymentStateSuccessImpl _value,
      $Res Function(_$PaymentStateSuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? tranNr = freezed,
    Object? raw = freezed,
  }) {
    return _then(_$PaymentStateSuccessImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      tranNr: freezed == tranNr
          ? _value.tranNr
          : tranNr // ignore: cast_nullable_to_non_nullable
              as String?,
      raw: freezed == raw
          ? _value._raw
          : raw // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc

class _$PaymentStateSuccessImpl implements PaymentStateSuccess {
  const _$PaymentStateSuccessImpl(
      {required this.message, this.tranNr, final Map<String, dynamic>? raw})
      : _raw = raw;

  @override
  final String message;
  @override
  final String? tranNr;
  final Map<String, dynamic>? _raw;
  @override
  Map<String, dynamic>? get raw {
    final value = _raw;
    if (value == null) return null;
    if (_raw is EqualUnmodifiableMapView) return _raw;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'PaymentState.success(message: $message, tranNr: $tranNr, raw: $raw)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentStateSuccessImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.tranNr, tranNr) || other.tranNr == tranNr) &&
            const DeepCollectionEquality().equals(other._raw, _raw));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, message, tranNr, const DeepCollectionEquality().hash(_raw));

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentStateSuccessImplCopyWith<_$PaymentStateSuccessImpl> get copyWith =>
      __$$PaymentStateSuccessImplCopyWithImpl<_$PaymentStateSuccessImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(String action) processing,
    required TResult Function(
            String message, String? tranNr, Map<String, dynamic>? raw)
        success,
    required TResult Function(String message, Map<String, dynamic>? raw)
        failure,
  }) {
    return success(message, tranNr, raw);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(String action)? processing,
    TResult? Function(
            String message, String? tranNr, Map<String, dynamic>? raw)?
        success,
    TResult? Function(String message, Map<String, dynamic>? raw)? failure,
  }) {
    return success?.call(message, tranNr, raw);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(String action)? processing,
    TResult Function(String message, String? tranNr, Map<String, dynamic>? raw)?
        success,
    TResult Function(String message, Map<String, dynamic>? raw)? failure,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(message, tranNr, raw);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PaymentStateIdle value) idle,
    required TResult Function(PaymentStateProcessing value) processing,
    required TResult Function(PaymentStateSuccess value) success,
    required TResult Function(PaymentStateFailure value) failure,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PaymentStateIdle value)? idle,
    TResult? Function(PaymentStateProcessing value)? processing,
    TResult? Function(PaymentStateSuccess value)? success,
    TResult? Function(PaymentStateFailure value)? failure,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PaymentStateIdle value)? idle,
    TResult Function(PaymentStateProcessing value)? processing,
    TResult Function(PaymentStateSuccess value)? success,
    TResult Function(PaymentStateFailure value)? failure,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class PaymentStateSuccess implements PaymentState {
  const factory PaymentStateSuccess(
      {required final String message,
      final String? tranNr,
      final Map<String, dynamic>? raw}) = _$PaymentStateSuccessImpl;

  String get message;
  String? get tranNr;
  Map<String, dynamic>? get raw;

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentStateSuccessImplCopyWith<_$PaymentStateSuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PaymentStateFailureImplCopyWith<$Res> {
  factory _$$PaymentStateFailureImplCopyWith(_$PaymentStateFailureImpl value,
          $Res Function(_$PaymentStateFailureImpl) then) =
      __$$PaymentStateFailureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message, Map<String, dynamic>? raw});
}

/// @nodoc
class __$$PaymentStateFailureImplCopyWithImpl<$Res>
    extends _$PaymentStateCopyWithImpl<$Res, _$PaymentStateFailureImpl>
    implements _$$PaymentStateFailureImplCopyWith<$Res> {
  __$$PaymentStateFailureImplCopyWithImpl(_$PaymentStateFailureImpl _value,
      $Res Function(_$PaymentStateFailureImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? raw = freezed,
  }) {
    return _then(_$PaymentStateFailureImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      raw: freezed == raw
          ? _value._raw
          : raw // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc

class _$PaymentStateFailureImpl implements PaymentStateFailure {
  const _$PaymentStateFailureImpl(
      {required this.message, final Map<String, dynamic>? raw})
      : _raw = raw;

  @override
  final String message;
  final Map<String, dynamic>? _raw;
  @override
  Map<String, dynamic>? get raw {
    final value = _raw;
    if (value == null) return null;
    if (_raw is EqualUnmodifiableMapView) return _raw;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'PaymentState.failure(message: $message, raw: $raw)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentStateFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._raw, _raw));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, message, const DeepCollectionEquality().hash(_raw));

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentStateFailureImplCopyWith<_$PaymentStateFailureImpl> get copyWith =>
      __$$PaymentStateFailureImplCopyWithImpl<_$PaymentStateFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(String action) processing,
    required TResult Function(
            String message, String? tranNr, Map<String, dynamic>? raw)
        success,
    required TResult Function(String message, Map<String, dynamic>? raw)
        failure,
  }) {
    return failure(message, raw);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(String action)? processing,
    TResult? Function(
            String message, String? tranNr, Map<String, dynamic>? raw)?
        success,
    TResult? Function(String message, Map<String, dynamic>? raw)? failure,
  }) {
    return failure?.call(message, raw);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(String action)? processing,
    TResult Function(String message, String? tranNr, Map<String, dynamic>? raw)?
        success,
    TResult Function(String message, Map<String, dynamic>? raw)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(message, raw);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PaymentStateIdle value) idle,
    required TResult Function(PaymentStateProcessing value) processing,
    required TResult Function(PaymentStateSuccess value) success,
    required TResult Function(PaymentStateFailure value) failure,
  }) {
    return failure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PaymentStateIdle value)? idle,
    TResult? Function(PaymentStateProcessing value)? processing,
    TResult? Function(PaymentStateSuccess value)? success,
    TResult? Function(PaymentStateFailure value)? failure,
  }) {
    return failure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PaymentStateIdle value)? idle,
    TResult Function(PaymentStateProcessing value)? processing,
    TResult Function(PaymentStateSuccess value)? success,
    TResult Function(PaymentStateFailure value)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(this);
    }
    return orElse();
  }
}

abstract class PaymentStateFailure implements PaymentState {
  const factory PaymentStateFailure(
      {required final String message,
      final Map<String, dynamic>? raw}) = _$PaymentStateFailureImpl;

  String get message;
  Map<String, dynamic>? get raw;

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentStateFailureImplCopyWith<_$PaymentStateFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
