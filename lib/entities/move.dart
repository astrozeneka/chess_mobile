import 'package:chess_mobile/entities/pawn.dart';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'move.freezed.dart';
part 'move.g.dart';

class IntPairConverter implements JsonConverter<(int, int), List<dynamic>> {
  const IntPairConverter();

  @override
  (int, int) fromJson(List<dynamic> json) => (json[0] as int, json[1] as int);

  @override
  List<int> toJson((int, int) object) => [object.$1, object.$2];
}

@freezed
class Move with _$Move {
  const factory Move({
    @IntPairConverter() required (int, int) from,
    @IntPairConverter() required (int, int) to,
    required bool isCastle,
    required bool isCapture,
    required bool isEnPassant,
    required bool isPromotion,
    required bool isCheck,
    PawnType? promotionType, // null unless isPromotion is true
  }) = _Move;

  factory Move.fromJson(Map<String, dynamic> json) => _$MoveFromJson(json);
}