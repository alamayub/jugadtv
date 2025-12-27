import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../models/stream_model.dart';
import '../providers/iptv_providers.dart';
import '../providers/player_provider.dart';

class PlayerWidget extends HookConsumerWidget {
  const PlayerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final channel = ref.watch(selectedChannelProvider);
    final stream = ref.watch(playerControllerProvider.select((s) => s.stream));

    if (stream == null) {
      return const AspectRatio(
        aspectRatio: 16 / 9,
        child: Center(child: Text('Select a channel or stream')),
      );
    }

    final notifier = ref.read(playerControllerProvider.notifier);
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        children: [
          Video(
            controller: VideoController(notifier.player),
            fit: BoxFit.contain,
          ),
          if (stream.channel == channel?.id &&
              channel != null &&
              channel.streams.length > 1)
            Positioned(
              left: 8,
              top: 8,
              child: PopupMenuButton<StreamModel>(
                initialValue: stream,
                tooltip: 'Change Quality',
                icon: Icon(Icons.stream),
                onSelected: (v) =>
                    ref.read(playerControllerProvider.notifier).play(v),
                itemBuilder: (_) => channel.streams
                    .map(
                      (c) => PopupMenuItem(
                        value: c,
                        child: Text(
                          "Stream 1${c.quality != null ? ' - ${c.quality}' : ''}",
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
        ],
      ),
    );
  }
}
