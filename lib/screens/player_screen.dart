// import 'package:flutter/material.dart';
// import 'package:better_player/better_player.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import '../models/stream.dart';
// import '../providers/channel_providers.dart';
// import '../services/iptv_api.dart'; // your IPTVApi fetcher

// class PlayerScreen extends ConsumerStatefulWidget {
//   final String channelId;
//   final String channelName;

//   const PlayerScreen({
//     super.key,
//     required this.channelId,
//     required this.channelName,
//   });

//   @override
//   ConsumerState<PlayerScreen> createState() => _PlayerScreenState();
// }

// class _PlayerScreenState extends ConsumerState<PlayerScreen> {
//   BetterPlayerController? _controller;
//   List<StreamItem> _streams = [];
//   bool _switching = false;

//   @override
//   void initState() {
//     super.initState();

//     // Initialize after first frame to avoid channel errors
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       final streams = await IPTVApi.fetchStreams(widget.channelId);
//       if (streams.isEmpty) return;

//       setState(() => _streams = streams);

//       // Set first stream as active
//       ref.read(activeStreamProvider.notifier).state = streams[0];

//       _setupPlayer(streams);
//     });
//   }

//   void _setupPlayer(List<StreamItem> streams) {
//     final resolutions = {for (var s in streams) s.label: s.url};

//     final dataSource = BetterPlayerDataSource(
//       BetterPlayerDataSourceType.network,
//       streams[0].url,
//       videoFormat: BetterPlayerVideoFormat.hls,
//       resolutions: resolutions,
//       bufferingConfiguration: BetterPlayerBufferingConfiguration(
//         minBufferMs: 500,
//         maxBufferMs: 2000,
//         bufferForPlaybackMs: 300,
//         bufferForPlaybackAfterRebufferMs: 500,
//       ),
//     );

//     _controller = BetterPlayerController(
//       BetterPlayerConfiguration(
//         aspectRatio: 16 / 9,
//         autoPlay: true,
//         handleLifecycle: true,
//         allowedScreenSleep: false,
//         autoDetectFullscreenDeviceOrientation: true,
//         errorBuilder: (context, errorMessage) {
//           // Auto downgrade if network fails
//           _autoDowngradeStream();
//           return Center(
//             child: Text(
//               "Playback error, switching quality...",
//               style: const TextStyle(color: Colors.white),
//             ),
//           );
//         },
//       ),
//       betterPlayerDataSource: dataSource,
//     );
//   }

//   void _autoDowngradeStream() {
//     if (_switching) return;

//     final currentIndex = _streams.indexOf(ref.read(activeStreamProvider)!);
//     if (currentIndex + 1 < _streams.length) {
//       _switching = true;
//       _switchStream(currentIndex + 1);
//       Future.delayed(const Duration(seconds: 2), () => _switching = false);
//     }
//   }

//   void _switchStream(int index) {
//     if (index >= _streams.length) return;

//     final newStream = _streams[index];
//     ref.read(activeStreamProvider.notifier).state = newStream;

//     _controller?.setupDataSource(
//       BetterPlayerDataSource(
//         BetterPlayerDataSourceType.network,
//         newStream.url,
//         videoFormat: BetterPlayerVideoFormat.hls,
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _controller?.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final currentStream = ref.watch(activeStreamProvider);

//     return Scaffold(
//       appBar: AppBar(title: Text(widget.channelName)),
//       body: Column(
//         children: [
//           if (_controller != null)
//             Expanded(child: BetterPlayer(controller: _controller!))
//           else
//             const Expanded(child: Center(child: CircularProgressIndicator())),
//           if (_streams.isNotEmpty && currentStream != null)
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Text("Quality: ${currentStream.label}"),
//             ),
//           if (_streams.isNotEmpty)
//             PopupMenuButton<StreamItem>(
//               icon: const Icon(Icons.high_quality),
//               onSelected: (stream) {
//                 final index = _streams.indexOf(stream);
//                 _switchStream(index);
//               },
//               itemBuilder: (_) => _streams.map((s) {
//                 final isActive = s == currentStream;
//                 return PopupMenuItem(
//                   value: s,
//                   child: Row(
//                     children: [
//                       Text(s.label),
//                       if (isActive)
//                         const Padding(
//                           padding: EdgeInsets.only(left: 8),
//                           child: Icon(Icons.check, size: 16),
//                         ),
//                     ],
//                   ),
//                 );
//               }).toList(),
//             ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/player_provider.dart';
import '../widgets/generic/data_view_widget.dart';
import '../widgets/player_widget.dart';

class StreamPlayer extends HookConsumerWidget {
  const StreamPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedChannel = ref.watch(selectedChannelProvider);
    return Scaffold(
      appBar: AppBar(title: Text(selectedChannel?.name ?? 'Live Stream')),
      body: DataViewWidget(
        provider: streamListByChannelIdProvider,
        dataBuilder: (streams) {
          if (streams.isEmpty) {
            return const Center(child: Text('No streams available'));
          }

          // Reset index when channel changes
          ref.listenManual(streamListByChannelIdProvider, (_, next) {
            if (next.hasValue && next.value!.isNotEmpty) {
              ref.read(selectedStreamIndexProvider.notifier).state = 0;
            }
          });

          return PlayerWidget(streams: streams);
        },
      ),
    );
  }
}
