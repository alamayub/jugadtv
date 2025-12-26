// import 'dart:developer' show log;

// import 'package:flutter/foundation.dart' show compute;
// import 'package:flutter/material.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';

// import '../models/channel.dart';
// import '../providers/channel_providers.dart';
// import '../widgets/channel_tile.dart';
// import '../widgets/generic/data_view_widget.dart';
// import '../widgets/generic/error_retry_widget.dart';
// import '../widgets/generic/loader_widget.dart';

// Future<Map<String, List<Channel>>> groupChannelsAsync(List<Channel> channels) {
//   return compute(_groupChannels, channels);
// }

// Map<String, List<Channel>> _groupChannels(List<Channel> channels) {
//   final Map<String, List<Channel>> grouped = {};

//   for (final c in channels) {
//     final cats = c.categories.isEmpty ? ['Other'] : c.categories;
//     for (final cat in cats) {
//       grouped.putIfAbsent(cat, () => []).add(c);
//     }
//   }

//   return grouped;
// }

// class HomeScreen extends HookConsumerWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final channels = ref.watch(filteredChannelsProvider);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('IPTV'),
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(48),
//           child: Padding(
//             padding: const EdgeInsets.all(8),
//             child: TextField(
//               onChanged: (v) => ref.read(searchProvider.notifier).state = v,
//               decoration: const InputDecoration(
//                 hintText: 'Search channel...',
//                 filled: true,
//               ),
//             ),
//           ),
//         ),
//         actions: [CountryFilterButton(), LanguageFilterButton()],
//       ),
//       body: DataViewWidget(
//         provider: channelsProvider,
//         dataBuilder: (data) {
//           return FutureBuilder<Map<String, List<Channel>>>(
//             future: groupChannelsAsync(channels),
//             builder: (context, snapshot) {
//               if (snapshot.connectionState == ConnectionState.waiting) {
//                 return const LoaderWidget();
//               } else if (snapshot.hasError) {
//                 return ErrorRetryWidget(
//                   error: snapshot.error ?? 'Error while computing channels!',
//                   onRetry: () {},
//                 );
//               } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//                 return const Center(child: Text('No channels found.'));
//               } else {
//                 final grouped = snapshot.data!;
//                 final entries = grouped.entries.toList();
//                 log("Grouped channels: ${grouped.length}");

//                 return ListView.builder(
//                   itemCount: entries.length,
//                   itemBuilder: (context, index) {
//                     final entry = entries[index];
//                     return ExpansionTile(
//                       title: Text(entry.key.toUpperCase()),
//                       children: entry.value.map((ch) {
//                         return ChannelTile(channel: ch, onTap: () {});
//                       }).toList(),
//                     );
//                   },
//                 );
//               }
//             },
//           );
//         },
//       ),
//     );
//   }
// }

// class CountryFilterButton extends HookConsumerWidget {
//   const CountryFilterButton({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final channels = ref.watch(channelsProvider).value ?? [];
//     final countries = channels
//         .map((c) => c.country)
//         .whereType<String>()
//         .toSet();

//     return PopupMenuButton<String>(
//       icon: const Icon(Icons.public),
//       onSelected: (v) => ref.read(countryProvider.notifier).state = v,
//       itemBuilder: (_) => countries
//           .map((c) => PopupMenuItem(value: c, child: Text(c)))
//           .toList(),
//     );
//   }
// }

// class LanguageFilterButton extends HookConsumerWidget {
//   const LanguageFilterButton({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final channels = ref.watch(channelsProvider).value ?? [];
//     final langs = channels.expand((c) => c.languages).toSet();

//     return PopupMenuButton<String>(
//       icon: const Icon(Icons.language),
//       onSelected: (v) => ref.read(languageProvider.notifier).state = v,
//       itemBuilder: (_) =>
//           langs.map((l) => PopupMenuItem(value: l, child: Text(l))).toList(),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../widgets/categories_list_widget.dart';
import '../widgets/country_filter_button.dart';
import '../widgets/language_filter_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('IPTV'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              // onChanged: (v) => ref.read(searchProvider.notifier).state = v,
              decoration: const InputDecoration(
                hintText: 'Search channel...',
                filled: true,
              ),
            ),
          ),
        ),
        actions: [CountryFilterButton()],
      ),
      body: const CategoriesListWidget(),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.tv), label: 'Channels'),
        ],
      ),
    );
  }
}
