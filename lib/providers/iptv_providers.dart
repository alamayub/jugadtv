import 'dart:developer';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:jugadtv/models/feed_model.dart';

import '../models/category_model.dart';
import '../models/channel_model.dart';
import '../models/country_model.dart';
import '../models/language_model.dart';
import '../models/stream_model.dart';
import '../services/iptv_service.dart';

final searchChannelProvider = StateProvider<String>((_) => '');
final channelsListprovider = StateProvider<List<ChannelModel>>((_) => []);
final filteredChannelsListProvider = Provider<List<ChannelModel>>((ref) {
  final channels = ref.watch(channelsListprovider);
  final search = ref.watch(searchChannelProvider).trim().toLowerCase();
  final selectedCategory = ref.watch(selectedCategoryProvider);
  final selectedCountry = ref.watch(selectedCountryProvider);
  final selectedLanguage = ref.watch(selectedLanguageProvider);
  final countries = ref.watch(countriesListProvider);

  var list = channels;

  // 🔍 Search filter
  if (search.isNotEmpty) {
    list = list.where((c) => c.name.toLowerCase().contains(search)).toList();
  }

  // 🏷 Category filter
  if (selectedCategory != null) {
    list = list
        .where((c) => c.categories.contains(selectedCategory.id))
        .toList();
  }

  // 🌍 Country filter
  if (selectedCountry != null) {
    list = list.where((c) => c.country == selectedCountry.code).toList();
  }

  // 🗣 Language filter (via country → languages)
  if (selectedLanguage != null) {
    // Countries that support the selected language
    final allowedCountryCodes = countries
        .where((country) => country.languages.contains(selectedLanguage.code))
        .map((c) => c.code)
        .toSet();

    list = list
        .where((channel) => allowedCountryCodes.contains(channel.country))
        .toList();
  }
  list = list.where((e) => e.streams.isNotEmpty).toList();
  log('LISTS: ${list.length}');
  return list;
});
final selectedChannelProvider = StateProvider<ChannelModel?>((_) => null);
final categoriesListProvider = StateProvider<List<CategoryModel>>((_) => []);
final selectedCategoryProvider = StateProvider<CategoryModel?>((_) => null);
final languagesListProvider = StateProvider<List<LanguageModel>>((_) => []);
final selectedLanguageProvider = StateProvider<LanguageModel?>((_) => null);
final countriesListProvider = StateProvider<List<CountryModel>>((_) => []);
final selectedCountryProvider = StateProvider<CountryModel?>((_) => null);
final feedsListProvider = StateProvider<List<FeedModel>>((_) => []);
final streamsListProvider = StateProvider<List<StreamModel>>((_) => []);
final filteredStreamsListProvider = StateProvider<List<StreamModel>>((ref) {
  final streams = ref.watch(streamsListProvider);
  final search = ref.watch(searchChannelProvider).trim().toLowerCase();
  var list = streams;
  if (search.isNotEmpty) {
    list = list.where((c) => c.title.toLowerCase().contains(search)).toList();
  }
  return list;
});

final iptvBootstrapProvider = FutureProvider<void>((ref) async {
  final service = ref.read(iptvServiceProvider);

  final results = await Future.wait([
    service.getChannels(),
    service.getCategories(),
    service.getLanguages(),
    service.getCountries(),
    service.getFeeds(),
    service.getStreams(),
    service.getLogos(),
  ]);

  final channels = results[0] as List<ChannelModel>;
  final categories = results[1] as List<CategoryModel>;
  final languages = results[2] as List<LanguageModel>;
  final countries = results[3] as List<CountryModel>;
  final feeds = results[4] as List<FeedModel>;
  final streams = results[5] as List<StreamModel>;
  final logos = results[6] as Map<String, String>;
  log('LOGOS: ${logos.entries.length}');

  /// 🔥 Build map: channelId -> streams
  final Map<String, List<StreamModel>> streamsByChannel = {};

  for (final stream in streams) {
    streamsByChannel
        .putIfAbsent((stream.channel ?? 'other'), () => [])
        .add(stream);
  }

  /// 🔥 Attach streams to channels
  final enrichedChannels = channels.map((channel) {
    final logo = logos[channel.id];
    final strs = streamsByChannel[channel.id] ?? const [];
    return channel.copyWith(logo: logo, streams: strs);
  }).toList();

  /// ✅ Store everything
  ref.read(channelsListprovider.notifier).state = enrichedChannels;
  ref.read(categoriesListProvider.notifier).state = categories;
  ref.read(languagesListProvider.notifier).state = languages;
  ref.read(countriesListProvider.notifier).state = countries;
  ref.read(feedsListProvider.notifier).state = feeds;
  ref.read(streamsListProvider.notifier).state = streams;
});
