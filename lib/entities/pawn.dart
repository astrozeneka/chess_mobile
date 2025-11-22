
import 'package:chess_mobile/entities/move.dart';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pawn.freezed.dart';
part 'pawn.g.dart';

@freezed
class Pawn with _$Pawn {
  const factory Pawn({
    required PawnType type,
    required PawnColor color,
    List<PawnState>? state,

    // Additional fields
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default([]) List<Move> possibleMoves,
  }) = _Pawn;

  factory Pawn.fromJson(Map<String, dynamic> json) => _$PawnFromJson(json);
}