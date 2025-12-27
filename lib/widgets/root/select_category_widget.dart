import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../models/category_model.dart';
import '../../providers/iptv_providers.dart';

class SelectCategoryWidget extends ConsumerWidget {
  const SelectCategoryWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesListProvider);
    final selected = ref.watch(selectedCategoryProvider);
    return PopupMenuButton<CategoryModel>(
      initialValue: selected,
      icon: Icon(Icons.category, size: 18),
      onSelected: (v) => ref.read(selectedCategoryProvider.notifier).state = v,
      itemBuilder: (_) => categories
          .map((c) => PopupMenuItem(value: c, child: Text(c.name)))
          .toList(),
    );
  }
}
