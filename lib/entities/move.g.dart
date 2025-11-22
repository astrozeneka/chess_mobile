// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'move.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MoveImpl _$$MoveImplFromJson(Map<String, dynamic> json) => _$MoveImpl(
  from: const IntPairConverter().fromJson(json['from'] as List),
  to: const IntPairConverter().fromJson(json['to'] as List),
  isCastle: json['isCastle'] as bool,
  isCapture: json['isCapture'] as bool,
  isEnPassant: json['isEnPassant'] as bool,
  isPromotion: json['isPromotion'] as bool,
  isCheck: json['isCheck'] as bool,
);

Map<String, dynamic> _$$MoveImplToJson(_$MoveImpl instance) =>
    <String, dynamic>{
      'from': const IntPairConverter().toJson(instance.from),
      'to': const IntPairConverter().toJson(instance.to),
      'isCastle': instance.isCastle,
      'isCapture': instance.isCapture,
      'isEnPassant': instance.isEnPassant,
      'isPromotion': instance.isPromotion,
      'isCheck': instance.isCheck,
    };
