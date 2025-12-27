import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../models/country_model.dart';
import '../../providers/iptv_providers.dart';

class SelectCountryWidget extends ConsumerWidget {
  const SelectCountryWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countries = ref.watch(countriesListProvider);
    final selected = ref.watch(selectedCountryProvider);
    return PopupMenuButton<CountryModel>(
      initialValue: selected,
      icon: selected == null
          ? const Icon(Icons.flag, size: 18)
          : Text('${selected.flag} ${selected.code.toUpperCase()}'),

      onSelected: (v) => ref.read(selectedCountryProvider.notifier).state = v,
      itemBuilder: (_) => countries
          .map(
            (c) => PopupMenuItem(
              value: c,
              child: Row(
                spacing: 6,
                children: [
                  Text(c.flag),
                  Expanded(child: Text(c.name)),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
