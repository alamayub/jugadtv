import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../providers/iptv_providers.dart';
import '../../providers/player_provider.dart';
import '../player_widget.dart';

class StreamsListWidget extends ConsumerWidget {
  const StreamsListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final streams = ref.watch(filteredStreamsListProvider);
    final count = context.isSmall
        ? 1
        : context.isMobile
        ? 2
        : context.isTablet
        ? 3
        : context.isDesktop
        ? 4
        : 5;
    final player = const PlayerWidget();
    final gridList = GridView.builder(
      padding: EdgeInsets.all(16).copyWith(top: 8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        crossAxisCount: count,
        mainAxisExtent: 64,
      ),
      itemCount: streams.length,
      itemBuilder: (context, index) {
        final stream = streams[index];
        return GestureDetector(
          onTap: () {
            ref.read(playerControllerProvider.notifier).play(stream);
          },
          child: Card(
            margin: EdgeInsets.zero,
            child: Center(
              child: Text(
                stream.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        );
      },
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        if (isMobile) {
          return Column(
            spacing: 8,
            children: [
              player,
              Expanded(child: gridList),
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 16, top: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: player,
                ),
              ),
            ),
            Expanded(child: gridList),
          ],
        );
      },
    );
  }
}
