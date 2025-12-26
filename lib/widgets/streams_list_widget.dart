import 'package:flutter/material.dart';

import '../providers/iptv_providers.dart';
import 'generic/data_view_widget.dart';
import 'player_widget.dart';

class StreamsListWidget extends StatelessWidget {
  const StreamsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DataViewWidget(
      provider: streamListProvider,
      dataBuilder: (data) => PlayerWidget(streams: data),
    );
  }
}
