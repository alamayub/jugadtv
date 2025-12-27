import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../providers/iptv_providers.dart';
import '../../providers/player_provider.dart';
import '../fullscreen_player.dart';
import '../generic/loader_widget.dart';

class ChannelsListWidget extends ConsumerWidget {
  const ChannelsListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = context.isSmall
        ? 1
        : context.isMobile
        ? 2
        : context.isTablet
        ? 3
        : context.isDesktop
        ? 4
        : 5;
    final channels = ref.watch(filteredChannelsListProvider);
    final theme = Theme.of(context);
    return channels.isEmpty
        ? Center(child: Text('No channle found!'))
        : GridView.builder(
            padding: EdgeInsets.all(16).copyWith(top: 8),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              crossAxisCount: count,
              mainAxisExtent: 70,
            ),
            itemCount: channels.length,
            itemBuilder: (context, index) {
              final channel = channels[index];
              return GestureDetector(
                onTap: () {
                  ref.read(selectedChannelProvider.notifier).state = channel;
                  ref
                      .read(playerControllerProvider.notifier)
                      .play(channel.streams.first);
                  Future.microtask(
                    () => context.push(const FullscreenPlayer()),
                  );
                },
                child: Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      spacing: 6,
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: theme.cardColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: channel.logo != null
                              ? CachedNetworkImage(
                                  imageUrl: channel.logo!,
                                  errorWidget: (context, url, error) =>
                                      Center(child: Icon(Icons.tv)),
                                  progressIndicatorBuilder:
                                      (context, url, progress) => LoaderWidget(
                                        progress: progress.progress,
                                      ),
                                  fit: BoxFit.contain,
                                )
                              : Center(child: Icon(Icons.tv)),
                        ),
                        Expanded(
                          child: Column(
                            spacing: 4,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${channel.name} - ${channel.streams.length}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(height: 1),
                              ),
                              Text(
                                'Streams - ${channel.streams.length}'
                                    .toUpperCase(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  height: 1,
                                  fontSize: 10,
                                  color: theme.hintColor,
                                ),
                              ),
                              Text(
                                'Lang - HI'.toUpperCase(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  height: 1,
                                  fontSize: 10,
                                  color: theme.hintColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
  }
}
