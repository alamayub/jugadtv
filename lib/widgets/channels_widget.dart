import 'package:flutter/material.dart';

import '../providers/iptv_providers.dart';
import 'channels_list_widget.dart';
import 'generic/data_view_widget.dart';

class ChannelsWidget extends StatelessWidget {
  final bool isNsfw;
  const ChannelsWidget({super.key, this.isNsfw = false});

  @override
  Widget build(BuildContext context) {
    return DataViewWidget(
      provider: channelsListProvider,
      dataBuilder: (channels) => ChannelsListWidget(
        channels: channels.where((e) => e.isNsfw == isNsfw).toList(),
      ),
    );
  }
}