import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';

import '../models/category_model.dart';
import '../models/channel_model.dart';
import '../models/country_model.dart';
import '../models/language_model.dart';
import '../models/stream_model.dart';
import '../services/iptv_service.dart';

final categoriesListprovider = FutureProvider<List<CategoryModel>>((ref) async {
  final iptvProvider = ref.watch(iptvServiceProvider);
  return iptvProvider.getCategories();
});
final selectedcategoryProvider = StateProvider<CategoryModel?>((ref) => null);

final languagesListprovider = FutureProvider<List<LanguageModel>>((ref) async {
  final iptvProvider = ref.watch(iptvServiceProvider);
  return iptvProvider.getLanguages();
});
final selectedLanguageProvider = StateProvider<LanguageModel?>((ref) => null);

final countriesListprovider = FutureProvider<List<CountryModel>>((ref) async {
  final iptvProvider = ref.watch(iptvServiceProvider);
  return iptvProvider.getCountries();
});
final selectedCountryProvider = StateProvider<CountryModel?>((ref) => null);

final searchProvider = StateProvider<String>((_) => '');
final countryProvider = StateProvider<String?>((_) => null);
final languageProvider = StateProvider<String?>((_) => null);
final channelsListProvider = FutureProvider<List<ChannelModel>>((ref) async {
  final iptvProvider = ref.watch(iptvServiceProvider);
  return iptvProvider.getChannels();
});

final streamListProvider = FutureProvider<List<StreamModel>>((ref) async {
  final iptvProvider = ref.watch(iptvServiceProvider);
  return iptvProvider.getStreams();
});
