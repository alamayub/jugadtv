import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/constants.dart';
import '../config/extensions.dart';
import '../models/category_model.dart';
import '../models/channel_model.dart';
import '../models/country_model.dart';
import '../models/feed_model.dart';
import '../models/language_model.dart';
import '../models/stream_model.dart';

@immutable
class IPTVService {
  final Ref ref;
  const IPTVService(this.ref);

  // fetch channels
  Future<List<ChannelModel>> getChannels() async {
    return ref.apiGet(ApiContants.channels).then((data) {
      final List lists = data as List;
      return lists
          .map((e) => ChannelModel.fromMap(e as Map<String, dynamic>))
          .toList();
    });
  }

  // fetch feeds
  Future<List<FeedModel>> getFeeds() async {
    return ref.apiGet(ApiContants.feeds).then((data) {
      final List lists = data as List;
      return lists
          .map((e) => FeedModel.fromMap(e as Map<String, dynamic>))
          .toList();
    });
  }

  // fetch categories
  Future<List<CategoryModel>> getCategories() async {
    return ref.apiGet(ApiContants.categories).then((data) {
      final List lists = data as List;
      return lists
          .map((e) => CategoryModel.fromMap(e as Map<String, dynamic>))
          .toList();
    });
  }

  // fetch languages
  Future<List<LanguageModel>> getLanguages() async {
    return ref.apiGet(ApiContants.languages).then((data) {
      final List lists = data as List;
      return lists
          .map((e) => LanguageModel.fromMap(e as Map<String, dynamic>))
          .toList();
    });
  }

  // fetch countries
  Future<List<CountryModel>> getCountries() async {
    return ref.apiGet(ApiContants.countries).then((data) {
      final List lists = data as List;
      return lists
          .map((e) => CountryModel.fromMap(e as Map<String, dynamic>))
          .toList();
    });
  }

  // fetch streams
  Future<List<StreamModel>> getStreams() async {
    return ref.apiGet(ApiContants.streams).then((data) {
      final List lists = data as List;
      return lists
          .map((e) => StreamModel.fromMap(e as Map<String, dynamic>))
          .toList();
    });
  }

  // fetch logo
  Future<Map<String, String>> getLogos() async {
    return ref.apiGet(ApiContants.logos).then((data) {
      final logoMap = _buildChannelLogoMap(data);
      return logoMap;
    });
  }
}

final iptvServiceProvider = Provider<IPTVService>((ref) {
  return IPTVService(ref);
});

Map<String, String> _buildChannelLogoMap(List<dynamic> logos) {
  final Map<String, String> map = {};

  for (final item in logos) {
    final channel = item['channel'] as String?;
    final url = item['url'] as String?;

    if (channel == null || url == null || channel.isEmpty) continue;

    // First logo wins (usually higher resolution)
    map.putIfAbsent(channel, () => url);
  }

  return map;
}
