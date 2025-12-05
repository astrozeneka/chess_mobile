
// Enumeration PawnType
import 'package:json_annotation/json_annotation.dart';

enum PawnType {
  @JsonValue("K")
  KING,
  @JsonValue("Q")
  QUEEN,
  @JsonValue("R")
  ROOK,
  @JsonValue("B")
  BISHOP,
  @JsonValue("N")
  KNIGHT,
  @JsonValue("P")
  PAWN,
}

enum PawnColor {
  @JsonValue("W")
  WHITE,
  @JsonValue("B")
  BLACK,
}

enum PawnState {
  @JsonValue("CAN_DOUBLE_MOVE")
  CAN_DOUBLE_MOVE,
  @JsonValue("HAS_DOUBLE_MOVED")
  HAS_DOUBLE_MOVED,
  @JsonValue("CAN_CASTLE_KINGSIDE")
  CAN_CASTLE_KINGSIDE,
  @JsonValue("CAN_CASTLE_QUEENSIDE")
  CAN_CASTLE_QUEENSIDE,
}

enum GameStatus {
  @JsonValue("ONGOING")
  ONGOING,
  @JsonValue("CHECKMATE")
  CHECKMATE,
  @JsonValue("STALEMATE")
  STALEMATE,
  @JsonValue("DRAW")
  DRAW,
}