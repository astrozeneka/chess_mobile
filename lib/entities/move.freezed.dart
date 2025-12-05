// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'move.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Move _$MoveFromJson(Map<String, dynamic> json) {
  return _Move.fromJson(json);
}

/// @nodoc
mixin _$Move {
  @IntPairConverter()
  (int, int) get from => throw _privateConstructorUsedError;
  @IntPairConverter()
  (int, int) get to => throw _privateConstructorUsedError;
  bool get isCastle => throw _privateConstructorUsedError;
  bool get isCapture => throw _privateConstructorUsedError;
  bool get isEnPassant => throw _privateConstructorUsedError;
  bool get isPromotion => throw _privateConstructorUsedError;
  bool get isCheck => throw _privateConstructorUsedError;
  PawnType? get promotionType => throw _privateConstructorUsedError;

  /// Serializes this Move to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Move
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MoveCopyWith<Move> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MoveCopyWith<$Res> {
  factory $MoveCopyWith(Move value, $Res Function(Move) then) =
      _$MoveCopyWithImpl<$Res, Move>;
  @useResult
  $Res call({
    @IntPairConverter() (int, int) from,
    @IntPairConverter() (int, int) to,
    bool isCastle,
    bool isCapture,
    bool isEnPassant,
    bool isPromotion,
    bool isCheck,
    PawnType? promotionType,
  });
}

/// @nodoc
class _$MoveCopyWithImpl<$Res, $Val extends Move>
    implements $MoveCopyWith<$Res> {
  _$MoveCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Move
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? from = null,
    Object? to = null,
    Object? isCastle = null,
    Object? isCapture = null,
    Object? isEnPassant = null,
    Object? isPromotion = null,
    Object? isCheck = null,
    Object? promotionType = freezed,
  }) {
    return _then(
      _value.copyWith(
            from: null == from
                ? _value.from
                : from // ignore: cast_nullable_to_non_nullable
                      as (int, int),
            to: null == to
                ? _value.to
                : to // ignore: cast_nullable_to_non_nullable
                      as (int, int),
            isCastle: null == isCastle
                ? _value.isCastle
                : isCastle // ignore: cast_nullable_to_non_nullable
                      as bool,
            isCapture: null == isCapture
                ? _value.isCapture
                : isCapture // ignore: cast_nullable_to_non_nullable
                      as bool,
            isEnPassant: null == isEnPassant
                ? _value.isEnPassant
                : isEnPassant // ignore: cast_nullable_to_non_nullable
                      as bool,
            isPromotion: null == isPromotion
                ? _value.isPromotion
                : isPromotion // ignore: cast_nullable_to_non_nullable
                      as bool,
            isCheck: null == isCheck
                ? _value.isCheck
                : isCheck // ignore: cast_nullable_to_non_nullable
                      as bool,
            promotionType: freezed == promotionType
                ? _value.promotionType
                : promotionType // ignore: cast_nullable_to_non_nullable
                      as PawnType?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MoveImplCopyWith<$Res> implements $MoveCopyWith<$Res> {
  factory _$$MoveImplCopyWith(
    _$MoveImpl value,
    $Res Function(_$MoveImpl) then,
  ) = __$$MoveImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @IntPairConverter() (int, int) from,
    @IntPairConverter() (int, int) to,
    bool isCastle,
    bool isCapture,
    bool isEnPassant,
    bool isPromotion,
    bool isCheck,
    PawnType? promotionType,
  });
}

/// @nodoc
class __$$MoveImplCopyWithImpl<$Res>
    extends _$MoveCopyWithImpl<$Res, _$MoveImpl>
    implements _$$MoveImplCopyWith<$Res> {
  __$$MoveImplCopyWithImpl(_$MoveImpl _value, $Res Function(_$MoveImpl) _then)
    : super(_value, _then);

  /// Create a copy of Move
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? from = null,
    Object? to = null,
    Object? isCastle = null,
    Object? isCapture = null,
    Object? isEnPassant = null,
    Object? isPromotion = null,
    Object? isCheck = null,
    Object? promotionType = freezed,
  }) {
    return _then(
      _$MoveImpl(
        from: null == from
            ? _value.from
            : from // ignore: cast_nullable_to_non_nullable
                  as (int, int),
        to: null == to
            ? _value.to
            : to // ignore: cast_nullable_to_non_nullable
                  as (int, int),
        isCastle: null == isCastle
            ? _value.isCastle
            : isCastle // ignore: cast_nullable_to_non_nullable
                  as bool,
        isCapture: null == isCapture
            ? _value.isCapture
            : isCapture // ignore: cast_nullable_to_non_nullable
                  as bool,
        isEnPassant: null == isEnPassant
            ? _value.isEnPassant
            : isEnPassant // ignore: cast_nullable_to_non_nullable
                  as bool,
        isPromotion: null == isPromotion
            ? _value.isPromotion
            : isPromotion // ignore: cast_nullable_to_non_nullable
                  as bool,
        isCheck: null == isCheck
            ? _value.isCheck
            : isCheck // ignore: cast_nullable_to_non_nullable
                  as bool,
        promotionType: freezed == promotionType
            ? _value.promotionType
            : promotionType // ignore: cast_nullable_to_non_nullable
                  as PawnType?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MoveImpl implements _Move {
  const _$MoveImpl({
    @IntPairConverter() required this.from,
    @IntPairConverter() required this.to,
    required this.isCastle,
    required this.isCapture,
    required this.isEnPassant,
    required this.isPromotion,
    required this.isCheck,
    this.promotionType,
  });

  factory _$MoveImpl.fromJson(Map<String, dynamic> json) =>
      _$$MoveImplFromJson(json);

  @override
  @IntPairConverter()
  final (int, int) from;
  @override
  @IntPairConverter()
  final (int, int) to;
  @override
  final bool isCastle;
  @override
  final bool isCapture;
  @override
  final bool isEnPassant;
  @override
  final bool isPromotion;
  @override
  final bool isCheck;
  @override
  final PawnType? promotionType;

  @override
  String toString() {
    return 'Move(from: $from, to: $to, isCastle: $isCastle, isCapture: $isCapture, isEnPassant: $isEnPassant, isPromotion: $isPromotion, isCheck: $isCheck, promotionType: $promotionType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MoveImpl &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.isCastle, isCastle) ||
                other.isCastle == isCastle) &&
            (identical(other.isCapture, isCapture) ||
                other.isCapture == isCapture) &&
            (identical(other.isEnPassant, isEnPassant) ||
                other.isEnPassant == isEnPassant) &&
            (identical(other.isPromotion, isPromotion) ||
                other.isPromotion == isPromotion) &&
            (identical(other.isCheck, isCheck) || other.isCheck == isCheck) &&
            (identical(other.promotionType, promotionType) ||
                other.promotionType == promotionType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    from,
    to,
    isCastle,
    isCapture,
    isEnPassant,
    isPromotion,
    isCheck,
    promotionType,
  );

  /// Create a copy of Move
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MoveImplCopyWith<_$MoveImpl> get copyWith =>
      __$$MoveImplCopyWithImpl<_$MoveImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MoveImplToJson(this);
  }
}

abstract class _Move implements Move {
  const factory _Move({
    @IntPairConverter() required final (int, int) from,
    @IntPairConverter() required final (int, int) to,
    required final bool isCastle,
    required final bool isCapture,
    required final bool isEnPassant,
    required final bool isPromotion,
    required final bool isCheck,
    final PawnType? promotionType,
  }) = _$MoveImpl;

  factory _Move.fromJson(Map<String, dynamic> json) = _$MoveImpl.fromJson;

  @override
  @IntPairConverter()
  (int, int) get from;
  @override
  @IntPairConverter()
  (int, int) get to;
  @override
  bool get isCastle;
  @override
  bool get isCapture;
  @override
  bool get isEnPassant;
  @override
  bool get isPromotion;
  @override
  bool get isCheck;
  @override
  PawnType? get promotionType;

  /// Create a copy of Move
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MoveImplCopyWith<_$MoveImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
