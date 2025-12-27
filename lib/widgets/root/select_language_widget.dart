import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../models/language_model.dart';
import '../../providers/iptv_providers.dart';

class SelectLanguageWidget extends ConsumerWidget {
  const SelectLanguageWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final languages = ref.watch(languagesListProvider);
    final selected = ref.watch(selectedLanguageProvider);
    return PopupMenuButton<LanguageModel>(
      initialValue: selected,
      icon: Row(
        spacing: 4,
        children: [
          const Icon(Icons.language, size: 18),
          Text(selected?.name ?? 'Language'),
        ],
      ),
      onSelected: (v) => ref.read(selectedLanguageProvider.notifier).state = v,
      itemBuilder: (_) => languages
          .map((c) => PopupMenuItem(value: c, child: Text(c.name)))
          .toList(),
    );
  }
}
