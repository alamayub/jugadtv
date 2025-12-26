import 'package:flutter/foundation.dart' show compute;
import 'package:flutter/material.dart';

import '../config/extensions.dart';
import '../models/channel_model.dart';
import '../providers/iptv_providers.dart';
import 'channels_list_widget.dart';
import 'generic/data_view_widget.dart';
import 'generic/error_retry_widget.dart';
import 'generic/loader_widget.dart';

Future<Map<String, List<ChannelModel>>> _groupChannelsAsync(
  List<ChannelModel> channels,
) {
  return compute(_groupChannels, channels);
}

Map<String, List<ChannelModel>> _groupChannels(List<ChannelModel> channels) {
  final Map<String, List<ChannelModel>> grouped = {};

  for (final c in channels) {
    final cats = c.categories.isEmpty ? ['Other'] : c.categories;
    for (final cat in cats) {
      grouped.putIfAbsent(cat, () => []).add(c);
    }
  }

  return grouped;
}

class CategoriesListWidget extends StatelessWidget {
  const CategoriesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DataViewWidget(
      provider: channelsListProvider,
      dataBuilder: (data) {
        return FutureBuilder<Map<String, List<ChannelModel>>>(
          future: _groupChannelsAsync(data),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const LoaderWidget();
            } else if (snapshot.hasError) {
              return ErrorRetryWidget(
                error: snapshot.error ?? 'Error while computing channels!',
                onRetry: () {},
              );
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('No channels found.'));
            } else {
              final grouped = snapshot.data!;
              final entries = grouped.entries.toList();
              return GridView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  crossAxisCount: 2,
                  childAspectRatio: 2,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      context.showAppBottomSheet(
                        ChannelsListWidget(channels: entries[index].value),
                      );
                    },
                    child: Card(
                      margin: EdgeInsets.zero,
                      child: Column(
                        spacing: 6,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            entries[index].key.toUpperCase(),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text('${entries[index].value.length} channels'),
                        ],
                      ),
                    ),
                  );
                },
                itemCount: entries.length,
              );
            }
          },
        );
      },
    );
  }
}
