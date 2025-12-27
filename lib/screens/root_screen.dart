import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/iptv_providers.dart';
import '../providers/nav_provider.dart';
import '../widgets/generic/data_view_widget.dart';
import '../widgets/root/search_channel_widget.dart';
import '../widgets/root/select_category_widget.dart';
import '../widgets/root/select_country_widget.dart';

class RootScreen extends ConsumerWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final body = ref.watch(navBodyProvider);
    final selectedIndex = ref.watch(currentSelectedIndexProvider);
    return Scaffold(
      appBar: AppBar(
        title: SearchChannelWidget(),
        actions: [SelectCategoryWidget(), SelectCountryWidget()],
      ),
      body: DataViewWidget(
        provider: iptvBootstrapProvider,
        dataBuilder: (_) => body[selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (x) => ref.read(currentSelectedIndexProvider.notifier).state = x,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.tv),
            label: 'Channels',
          ),
          // BottomNavigationBarItem(icon: const Icon(Icons.feed), label: 'Feeds'),
          BottomNavigationBarItem(
            icon: const Icon(Icons.stream),
            label: 'Streams',
          ),
        ],
      ),
    );
  }
}
