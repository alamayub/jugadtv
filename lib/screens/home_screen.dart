import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/iptv_providers.dart';
import '../providers/nav_provider.dart';

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final body = ref.watch(navBodyProvider);
    final selectedIndex = ref.watch(currentSelectedIndexProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('IPTV'),
        actions: [_CountryFilterButton()],
      ),
      body: body[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (x) => ref.read(currentSelectedIndexProvider.notifier).state = x,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Category',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.tv), label: 'Channels'),
          BottomNavigationBarItem(icon: Icon(Icons.stream), label: 'Streams'),
        ],
      ),
    );
  }
}

class _CountryFilterButton extends HookConsumerWidget {
  const _CountryFilterButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final channels = ref.watch(channelsListProvider).value ?? [];
    final countries = channels
        .map((c) => c.country)
        .whereType<String>()
        .toSet();

    return PopupMenuButton<String>(
      icon: const Icon(Icons.public),
      onSelected: (v) => ref.read(countryProvider.notifier).state = v,
      itemBuilder: (_) => countries
          .map((c) => PopupMenuItem(value: c, child: Text(c)))
          .toList(),
    );
  }
}
