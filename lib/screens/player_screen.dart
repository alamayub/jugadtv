import 'package:flutter/material.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../models/stream.dart';
import '../providers/channel_providers.dart';

class PlayerScreen extends ConsumerStatefulWidget {
  final String channelId;
  final String channelName;

  const PlayerScreen({super.key, required this.channelId, required this.channelName});

  @override
  ConsumerState<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends ConsumerState<PlayerScreen> {
  VlcPlayerController? controller;
  bool switching = false;

  void _play(StreamItem stream) {
    controller?.dispose();
    controller = VlcPlayerController.network(
      stream.url,
      autoPlay: true,
      hwAcc: HwAcc.full,
      options: VlcPlayerOptions(),
    );
    setState(() {});
  }

  void _downgrade(List<StreamItem> streams) {
    final index = ref.read(activeStreamIndexProvider.notifier).state;
    if (index + 1 >= streams.length || switching) return;

    switching = true;
    ref.read(activeStreamIndexProvider.notifier).state++;
    _play(streams[index + 1]);
    Future.delayed(const Duration(seconds: 2), () => switching = false);
  }

  @override
  Widget build(BuildContext context) {
    final streamsAsync = ref.watch(streamsProvider(widget.channelId));
    final activeIndex = ref.watch(activeStreamIndexProvider);

    return Scaffold(
      appBar: AppBar(title: Text(widget.channelName)),
      body: streamsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (streams) {
          if (streams.isEmpty) return const Center(child: Text('No streams'));

          final current = streams[activeIndex];
          controller ??= VlcPlayerController.network(
            current.url,
            autoPlay: true,
            hwAcc: HwAcc.full,
          );

          return Column(
            children: [
              Expanded(
                child: VlcPlayer(
                  controller: controller!,
                  aspectRatio: 16 / 9,
                  // onBuffering: () => _downgrade(streams),
                  // onError: () => _downgrade(streams),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text('Quality: ${current.label}', style: const TextStyle(color: Colors.grey)),
              ),
              PopupMenuButton<StreamItem>(
                icon: const Icon(Icons.high_quality),
                onSelected: _play,
                itemBuilder: (_) => streams.map((s) {
                  return PopupMenuItem(
                    value: s,
                    child: Row(
                      children: [
                        Text(s.label),
                        if (current.url == s.url) const Padding(
                          padding: EdgeInsets.only(left: 8),
                          child: Icon(Icons.check, size: 16),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}
