import 'package:json_annotation/json_annotation.dart';


class DateTimeConverter implements JsonConverter<DateTime?, String?> {
  const DateTimeConverter();

  @override
  DateTime? fromJson(String? json) => json == null ? null : DateTime.tryParse(json);

  @override
  String? toJson(DateTime? object) => object?.toUtc().toIso8601String();
}