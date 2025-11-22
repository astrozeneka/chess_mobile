// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pawn.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Pawn _$PawnFromJson(Map<String, dynamic> json) {
  return _Pawn.fromJson(json);
}

/// @nodoc
mixin _$Pawn {
  PawnType get type => throw _privateConstructorUsedError;
  PawnColor get color => throw _privateConstructorUsedError;
  List<PawnState>? get state =>
      throw _privateConstructorUsedError; // Additional fields
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<Move> get possibleMoves => throw _privateConstructorUsedError;

  /// Serializes this Pawn to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Pawn
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PawnCopyWith<Pawn> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PawnCopyWith<$Res> {
  factory $PawnCopyWith(Pawn value, $Res Function(Pawn) then) =
      _$PawnCopyWithImpl<$Res, Pawn>;
  @useResult
  $Res call({
    PawnType type,
    PawnColor color,
    List<PawnState>? state,
    @JsonKey(includeFromJson: false, includeToJson: false)
    List<Move> possibleMoves,
  });
}

/// @nodoc
class _$PawnCopyWithImpl<$Res, $Val extends Pawn>
    implements $PawnCopyWith<$Res> {
  _$PawnCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Pawn
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? color = null,
    Object? state = freezed,
    Object? possibleMoves = null,
  }) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as PawnType,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as PawnColor,
            state: freezed == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as List<PawnState>?,
            possibleMoves: null == possibleMoves
                ? _value.possibleMoves
                : possibleMoves // ignore: cast_nullable_to_non_nullable
                      as List<Move>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PawnImplCopyWith<$Res> implements $PawnCopyWith<$Res> {
  factory _$$PawnImplCopyWith(
    _$PawnImpl value,
    $Res Function(_$PawnImpl) then,
  ) = __$$PawnImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    PawnType type,
    PawnColor color,
    List<PawnState>? state,
    @JsonKey(includeFromJson: false, includeToJson: false)
    List<Move> possibleMoves,
  });
}

/// @nodoc
class __$$PawnImplCopyWithImpl<$Res>
    extends _$PawnCopyWithImpl<$Res, _$PawnImpl>
    implements _$$PawnImplCopyWith<$Res> {
  __$$PawnImplCopyWithImpl(_$PawnImpl _value, $Res Function(_$PawnImpl) _then)
    : super(_value, _then);

  /// Create a copy of Pawn
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? color = null,
    Object? state = freezed,
    Object? possibleMoves = null,
  }) {
    return _then(
      _$PawnImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as PawnType,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as PawnColor,
        state: freezed == state
            ? _value._state
            : state // ignore: cast_nullable_to_non_nullable
                  as List<PawnState>?,
        possibleMoves: null == possibleMoves
            ? _value._possibleMoves
            : possibleMoves // ignore: cast_nullable_to_non_nullable
                  as List<Move>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PawnImpl implements _Pawn {
  const _$PawnImpl({
    required this.type,
    required this.color,
    final List<PawnState>? state,
    @JsonKey(includeFromJson: false, includeToJson: false)
    final List<Move> possibleMoves = const [],
  }) : _state = state,
       _possibleMoves = possibleMoves;

  factory _$PawnImpl.fromJson(Map<String, dynamic> json) =>
      _$$PawnImplFromJson(json);

  @override
  final PawnType type;
  @override
  final PawnColor color;
  final List<PawnState>? _state;
  @override
  List<PawnState>? get state {
    final value = _state;
    if (value == null) return null;
    if (_state is EqualUnmodifiableListView) return _state;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  // Additional fields
  final List<Move> _possibleMoves;
  // Additional fields
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<Move> get possibleMoves {
    if (_possibleMoves is EqualUnmodifiableListView) return _possibleMoves;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_possibleMoves);
  }

  @override
  String toString() {
    return 'Pawn(type: $type, color: $color, state: $state, possibleMoves: $possibleMoves)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PawnImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.color, color) || other.color == color) &&
            const DeepCollectionEquality().equals(other._state, _state) &&
            const DeepCollectionEquality().equals(
              other._possibleMoves,
              _possibleMoves,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    type,
    color,
    const DeepCollectionEquality().hash(_state),
    const DeepCollectionEquality().hash(_possibleMoves),
  );

  /// Create a copy of Pawn
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PawnImplCopyWith<_$PawnImpl> get copyWith =>
      __$$PawnImplCopyWithImpl<_$PawnImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PawnImplToJson(this);
  }
}

abstract class _Pawn implements Pawn {
  const factory _Pawn({
    required final PawnType type,
    required final PawnColor color,
    final List<PawnState>? state,
    @JsonKey(includeFromJson: false, includeToJson: false)
    final List<Move> possibleMoves,
  }) = _$PawnImpl;

  factory _Pawn.fromJson(Map<String, dynamic> json) = _$PawnImpl.fromJson;

  @override
  PawnType get type;
  @override
  PawnColor get color;
  @override
  List<PawnState>? get state; // Additional fields
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<Move> get possibleMoves;

  /// Create a copy of Pawn
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PawnImplCopyWith<_$PawnImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
