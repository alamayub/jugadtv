import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../models/stream_model.dart';
import '../providers/player_provider.dart';

class PlayerWidget extends HookConsumerWidget {
  final List<StreamModel> streams;

  const PlayerWidget({super.key, required this.streams});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(selectedStreamIndexProvider);
    final player = ref.watch(playerProvider);

    final controller = useMemoized(() => VideoController(player), [player]);

    final selectedUrl = (selectedIndex < streams.length)
        ? streams[selectedIndex].url
        : null;

    useEffect(() {
      if (selectedUrl != null) {
        log('selectedUrl: $selectedUrl');
        player.open(Media(selectedUrl));
      }
      return null;
    }, [selectedUrl]);

    return Column(
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: Video(controller: controller, controls: AdaptiveVideoControls),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            itemCount: streams.length,
            itemBuilder: (context, index) {
              return ListTile(
                selected: index == selectedIndex,
                title: Text(streams[index].title),
                trailing: index == selectedIndex
                    ? const Icon(Icons.play_arrow)
                    : null,
                onTap: () {
                  ref.read(selectedStreamIndexProvider.notifier).state = index;
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
