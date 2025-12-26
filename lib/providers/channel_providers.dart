import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';

import '../models/channel.dart';
import '../models/stream.dart';
import '../services/iptv_api.dart';

// Channels
final channelsProvider = FutureProvider<List<Channel>>((ref) async {
  return IPTVApi.fetchChannels();
});

// Filters
final searchProvider = StateProvider<String>((_) => '');
final countryProvider = StateProvider<String?>((_) => null);
final languageProvider = StateProvider<String?>((_) => null);

// Filtered channels
final filteredChannelsProvider = Provider<List<Channel>>((ref) {
  final channels = ref.watch(channelsProvider).value ?? [];
  final query = ref.watch(searchProvider).toLowerCase();
  final country = ref.watch(countryProvider);
  final language = ref.watch(languageProvider);

  return channels.where((c) {
    final matchSearch = c.name.toLowerCase().contains(query);
    final matchCountry = country == null || c.country == country;
    final matchLang = language == null || c.languages.contains(language);
    return matchSearch && matchCountry && matchLang;
  }).toList();
});

// Streams per channel
final streamsProvider = FutureProvider.family<List<StreamItem>, String>((ref, channelId) {
  return IPTVApi.fetchStreams(channelId);
});

// Selected stream index (for failover/quality)
final activeStreamIndexProvider = StateProvider<int>((_) => 0);
final activeStreamProvider = StateProvider<StreamItem?>((ref) => null);