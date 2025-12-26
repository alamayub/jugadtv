import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/extensions.dart';
import '../models/channel_model.dart';
import '../providers/player_provider.dart';
import '../screens/player_screen.dart';

class ChannelsListWidget extends HookConsumerWidget {
  final List<ChannelModel> channels;
  const ChannelsListWidget({super.key, required this.channels});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = useState<List<ChannelModel>>(channels);
    final searchController = useTextEditingController();

    searchController.addListener(() {
      final query = searchController.text.toLowerCase();
      entries.value = channels
          .where((c) => c.name.toLowerCase().contains(query))
          .toList();
    });
    return Column(
      spacing: 8,
      children: [
        TextField(
          controller: searchController,
          decoration: const InputDecoration(
            hintText: 'Search channel...',
            filled: true,
          ),
        ),
        Expanded(
          child: GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              crossAxisCount: 3,
              childAspectRatio: 2.5,
            ),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  ref.read(selectedChannelProvider.notifier).state =
                      entries.value[index];
                  context.push(const StreamPlayer());
                },
                child: Card(
                  margin: EdgeInsets.zero,
                  child: Center(
                    child: Text(
                      entries.value[index].name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              );
            },
            itemCount: entries.value.length,
          ),
        ),
      ],
    );
  }
}
