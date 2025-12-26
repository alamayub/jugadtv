import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../models/channel.dart';
import '../providers/channel_providers.dart';
import '../widgets/channel_tile.dart';
import 'player_screen.dart';

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final channelsAsync = ref.watch(channelsProvider);
    final channels = ref.watch(filteredChannelsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('IPTV'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              onChanged: (v) => ref.read(searchProvider.notifier).state = v,
              decoration: const InputDecoration(
                hintText: 'Search channel...',
                filled: true,
              ),
            ),
          ),
        ),
        actions: [CountryFilterButton(), LanguageFilterButton()],
      ),
      body: channelsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (_) {
          final grouped = <String, List<Channel>>{};
          for (final c in channels) {
            final cats = c.categories.isEmpty ? ['Other'] : c.categories;
            for (final cat in cats) {
              grouped.putIfAbsent(cat, () => []).add(c);
            }
          }

          return ListView(
            children: grouped.entries.map((e) {
              return ExpansionTile(
                title: Text(e.key.toUpperCase()),
                children: e.value.map((ch) {
                  return ChannelTile(
                    channel: ch,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PlayerScreen(
                            channelId: ch.id,
                            channelName: ch.name,
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class CountryFilterButton extends HookConsumerWidget {
  const CountryFilterButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final channels = ref.watch(channelsProvider).value ?? [];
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

class LanguageFilterButton extends HookConsumerWidget {
  const LanguageFilterButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final channels = ref.watch(channelsProvider).value ?? [];
    final langs = channels.expand((c) => c.languages).toSet();

    return PopupMenuButton<String>(
      icon: const Icon(Icons.language),
      onSelected: (v) => ref.read(languageProvider.notifier).state = v,
      itemBuilder: (_) =>
          langs.map((l) => PopupMenuItem(value: l, child: Text(l))).toList(),
    );
  }
}
