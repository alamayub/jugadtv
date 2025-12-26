import 'package:flutter/foundation.dart';

@immutable
class ApiContants {
  static const String baseUrl = 'https://iptv-org.github.io/api';
  static const String channels = '$baseUrl/channels.json';
  static const String feeds = '$baseUrl/feeds.json';
  static const String logos = '$baseUrl/logos.json';
  static const String streams = '$baseUrl/streams.json';
  static const String guides = '$baseUrl/guides.json';
  static const String categories = '$baseUrl/categories.json';
  static const String languages = '$baseUrl/languages.json';
  static const String countries = '$baseUrl/countries.json';
  static const String subdivisions = '$baseUrl/subdivisions.json';
  static const String cities = '$baseUrl/cities.json';
  static const String regions = '$baseUrl/regions.json';
  static const String timezones = '$baseUrl/timezones.json';
  static const String blocklist = '$baseUrl/blocklist.json';
  const ApiContants._();
}