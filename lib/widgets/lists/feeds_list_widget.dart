import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:jugadtv/config/extensions.dart';
import 'package:jugadtv/providers/iptv_providers.dart';

class FeedsListWidget extends ConsumerWidget {
  const FeedsListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feeds = ref.watch(feedsListProvider);
    final count = context.isSmall
        ? 1
        : context.isMobile
        ? 2
        : context.isTablet
        ? 3
        : context.isDesktop
        ? 4
        : 5;
    final cardHeight = context.isMobile
        ? 64.0
        : context.isTablet
        ? 72.0
        : 80.0;
    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.all(16).copyWith(top: 8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        crossAxisCount: count,
        mainAxisExtent: cardHeight,
      ),
      itemBuilder: (context, index) {
        final stream = feeds[index];
        return Card(
          margin: EdgeInsets.zero,
          child: Center(
            child: Text(
              stream.name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        );
      },
    );
  }
}
