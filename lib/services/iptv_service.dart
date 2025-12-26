import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/constants.dart';
import '../config/extensions.dart';
import '../models/category_model.dart';
import '../models/country_model.dart';
import '../models/language_model.dart';

@immutable
class IPTVService {
  final Ref ref;
  const IPTVService(this.ref);

  // fetch categories
  Future<List<CategoryModel>> getCategories() async {
    // try {
    //   final res = await http.get(Uri.parse(channelsUrl));
    //   final List data = jsonDecode(res.body);
    //   return data.map((e) => CategoryModel.fromMap(e)).toList();
    // } catch (e) {
    //   throw Exception('Failed to load channels: $e');
    // }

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
}

final iptvServiceProvider = Provider<IPTVService>((ref) {
  return IPTVService(ref);
});
