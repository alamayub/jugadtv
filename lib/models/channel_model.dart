import 'package:flutter/foundation.dart';

import 'stream_model.dart';

@immutable
class ChannelModel {
  final String id;
  final String name;
  final String country;
  final List<String> categories;
  final bool isNsfw;
  final List<StreamModel> streams;
  final String? logo;

  const ChannelModel({
    required this.id,
    required this.name,
    required this.country,
    required this.categories,
    required this.isNsfw,
    this.streams = const [],
    this.logo,
  });

  ChannelModel copyWith({
    String? id,
    String? name,
    String? country,
    List<String>? categories,
    bool? isNsfw,
    List<StreamModel>? streams,
    String? logo,
  }) {
    return ChannelModel(
      id: id ?? this.id,
      name: name ?? this.name,
      country: country ?? this.country,
      categories: categories ?? this.categories,
      isNsfw: isNsfw ?? this.isNsfw,
      streams: streams ?? this.streams,
      logo: logo ?? this.logo,
    );
  }

  factory ChannelModel.fromMap(Map<String, dynamic> map) {
    return ChannelModel(
      id: map['id'] as String,
      name: map['name'] as String,
      country: map['country'] as String,
      categories:
          (map['categories'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
      isNsfw: map['is_nsfw'] as bool,
    );
  }

  @override
  String toString() =>
      'ChannelModel(id: $id, name: $name, country: $country, categories: $categories, isNsfw: $isNsfw, streams: $streams, logo: $logo)';

  @override
  bool operator ==(covariant ChannelModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.country == country &&
        listEquals(other.categories, categories) &&
        other.isNsfw == isNsfw &&
        listEquals(other.streams, streams) &&
        other.logo == logo;
  }

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      country.hashCode ^
      categories.hashCode ^
      isNsfw.hashCode ^
      streams.hashCode ^
      logo.hashCode;
}
