import 'package:flutter/cupertino.dart';

@immutable
class StreamModel {
  final String? channel;
  final String? feed;
  final String title;
  final String url;
  final String? quality;
  const StreamModel({
    this.channel,
    this.feed,
    required this.title,
    required this.url,
    this.quality,
  });

  StreamModel copyWith({
    String? channel,
    String? feed,
    String? title,
    String? url,
    String? quality,
  }) {
    return StreamModel(
      channel: channel ?? this.channel,
      feed: feed ?? this.feed,
      title: title ?? this.title,
      url: url ?? this.url,
      quality: quality ?? this.quality,
    );
  }

  factory StreamModel.fromMap(Map<String, dynamic> map) {
    return StreamModel(
      channel: map['channel'] != null ? map['channel'] as String : null,
      feed: map['feed'] != null ? map['feed'] as String : null,
      title: map['title'] as String,
      url: map['url'] as String,
      quality: map['quality'] != null ? map['quality'] as String : null,
    );
  }

  @override
  String toString() =>
      'StreamModel(channel: $channel, feed: $feed, title: $title, url: $url, quality: $quality)';

  @override
  bool operator ==(covariant StreamModel other) {
    if (identical(this, other)) return true;

    return other.channel == channel &&
        other.feed == feed &&
        other.title == title &&
        other.url == url &&
        other.quality == quality;
  }

  @override
  int get hashCode =>
      channel.hashCode ^
      feed.hashCode ^
      title.hashCode ^
      url.hashCode ^
      quality.hashCode;
}
