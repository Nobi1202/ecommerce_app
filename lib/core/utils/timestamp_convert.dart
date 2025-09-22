import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

/// JsonConverter for non-nullable Firestore Timestamp <-> JSON
class TimestampConverter implements JsonConverter<Timestamp, Object?> {
  const TimestampConverter();

  @override
  Timestamp fromJson(Object? json) {
    if (json is Timestamp) return json;
    if (json is String) return Timestamp.fromDate(DateTime.parse(json));
    throw ArgumentError('Invalid timestamp format: $json');
  }

  @override
  Object? toJson(Timestamp object) {
    return object.toDate().toIso8601String();
  }
}

/// JsonConverter for nullable Firestore Timestamp <-> JSON
class NullableTimestampConverter implements JsonConverter<Timestamp?, Object?> {
  const NullableTimestampConverter();

  @override
  Timestamp? fromJson(Object? json) {
    if (json == null) return null;
    if (json is Timestamp) return json;
    if (json is String) return Timestamp.fromDate(DateTime.parse(json));
    throw ArgumentError('Invalid timestamp format: $json');
  }

  @override
  Object? toJson(Timestamp? object) {
    return object?.toDate().toIso8601String();
  }
}
