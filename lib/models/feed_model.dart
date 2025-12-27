import 'package:flutter/foundation.dart';

@immutable
class FeedModel {
  final String channel;
  final String id;
  final String name;
  final List<String> altNames;
  final bool isMain;
  final List<String> broadcastArea;
  final List<String> timezones;
  final List<String> languages;
  final String format;
  const FeedModel({
    required this.channel,
    required this.id,
    required this.name,
    required this.altNames,
    required this.isMain,
    required this.broadcastArea,
    required this.timezones,
    required this.languages,
    required this.format,
  });

  FeedModel copyWith({
    String? channel,
    String? id,
    String? name,
    List<String>? altNames,
    bool? isMain,
    List<String>? broadcastArea,
    List<String>? timezones,
    List<String>? languages,
    String? format,
  }) {
    return FeedModel(
      channel: channel ?? this.channel,
      id: id ?? this.id,
      name: name ?? this.name,
      altNames: altNames ?? this.altNames,
      isMain: isMain ?? this.isMain,
      broadcastArea: broadcastArea ?? this.broadcastArea,
      timezones: timezones ?? this.timezones,
      languages: languages ?? this.languages,
      format: format ?? this.format,
    );
  }

  factory FeedModel.fromMap(Map<String, dynamic> map) {
    return FeedModel(
      channel: map['channel'] as String,
      id: map['id'] as String,
      name: map['name'] as String,
      altNames:
          (map['alt_names'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
      isMain: map['is_main'] as bool,
      broadcastArea:
          (map['broadcast_area'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
      timezones:
          (map['timezones'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
      languages:
          (map['languages'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
      format: map['format'] as String,
    );
  }

  @override
  String toString() =>
      'FeedModel(channel: $channel, id: $id, name: $name, altNames: $altNames, isMain: $isMain, broadcastArea: $broadcastArea, timezones: $timezones, languages: $languages, format: $format)';

  @override
  bool operator ==(covariant FeedModel other) {
    if (identical(this, other)) return true;

    return other.channel == channel &&
        other.id == id &&
        other.name == name &&
        listEquals(other.altNames, altNames) &&
        other.isMain == isMain &&
        listEquals(other.broadcastArea, broadcastArea) &&
        listEquals(other.timezones, timezones) &&
        listEquals(other.languages, languages) &&
        other.format == format;
  }

  @override
  int get hashCode =>
      channel.hashCode ^
      id.hashCode ^
      name.hashCode ^
      altNames.hashCode ^
      isMain.hashCode ^
      broadcastArea.hashCode ^
      timezones.hashCode ^
      languages.hashCode ^
      format.hashCode;
}
