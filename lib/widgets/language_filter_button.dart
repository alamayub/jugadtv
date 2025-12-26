import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../models/language_model.dart';
import '../providers/iptv_providers.dart';
import 'generic/data_view_widget.dart';

class LanguageFilterButton extends ConsumerWidget {
  const LanguageFilterButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DataViewWidget(
      provider: languagesListprovider,
      dataBuilder: (data) {
        log(' languages count: ${data.length}');
        return PopupMenuButton<LanguageModel>(
          icon: const Icon(Icons.language),
          onSelected: (v) =>
              ref.read(selectedLanguageProvider.notifier).state = v,
          itemBuilder: (_) => data
              .map((l) => PopupMenuItem(value: l, child: Text(l.name)))
              .toList(),
        );
      },
    );
  }
}
