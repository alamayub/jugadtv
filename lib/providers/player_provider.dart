import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:media_kit/media_kit.dart';

import '../models/channel_model.dart';
import '../models/stream_model.dart';
import '../services/iptv_service.dart';

final selectedChannelProvider = StateProvider<ChannelModel?>((_) => null);

final selectedStreamIndexProvider = StateProvider<int>((_) => 0);

final streamListByChannelIdProvider = FutureProvider<List<StreamModel>>((
  ref,
) async {
  final channel = ref.watch(selectedChannelProvider);
  if (channel == null) return [];

  final iptvService = ref.watch(iptvServiceProvider);
  final streams = await iptvService.getStreams();

  return streams.where((s) => s.channel == channel.id).toList();
});

final playerProvider = Provider<Player>((ref) {
  final player = Player();

  // Keep player alive to avoid rebuffering on navigation
  ref.keepAlive();

  ref.onDispose(() {
    player.dispose();
  });

  return player;
});
