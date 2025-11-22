// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pawn.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PawnImpl _$$PawnImplFromJson(Map<String, dynamic> json) => _$PawnImpl(
  type: $enumDecode(_$PawnTypeEnumMap, json['type']),
  color: $enumDecode(_$PawnColorEnumMap, json['color']),
  state: (json['state'] as List<dynamic>?)
      ?.map((e) => $enumDecode(_$PawnStateEnumMap, e))
      .toList(),
);

Map<String, dynamic> _$$PawnImplToJson(_$PawnImpl instance) =>
    <String, dynamic>{
      'type': _$PawnTypeEnumMap[instance.type]!,
      'color': _$PawnColorEnumMap[instance.color]!,
      'state': instance.state?.map((e) => _$PawnStateEnumMap[e]!).toList(),
    };

const _$PawnTypeEnumMap = {
  PawnType.KING: 'K',
  PawnType.QUEEN: 'Q',
  PawnType.ROOK: 'R',
  PawnType.BISHOP: 'B',
  PawnType.KNIGHT: 'N',
  PawnType.PAWN: 'P',
};

const _$PawnColorEnumMap = {PawnColor.WHITE: 'W', PawnColor.BLACK: 'B'};

const _$PawnStateEnumMap = {
  PawnState.CAN_DOUBLE_MOVE: 'CAN_DOUBLE_MOVE',
  PawnState.HAS_DOUBLE_MOVED: 'HAS_DOUBLE_MOVED',
  PawnState.CAN_CASTLE_KINGSIDE: 'CAN_CASTLE_KINGSIDE',
  PawnState.CAN_CASTLE_QUEENSIDE: 'CAN_CASTLE_QUEENSIDE',
};
