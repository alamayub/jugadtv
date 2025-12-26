import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../models/country_model.dart';
import '../providers/iptv_providers.dart';
import './generic/data_view_widget.dart';

class CountryFilterButton extends ConsumerWidget {
  const CountryFilterButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DataViewWidget(
      provider: countriesListprovider,
      dataBuilder: (countries) {
        log('countries count: ${countries.length}');
        return PopupMenuButton<CountryModel>(
          icon: const Icon(Icons.public),
          onSelected: (v) =>
              ref.read(selectedCountryProvider.notifier).state = v,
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
      },
    );
  }
}
