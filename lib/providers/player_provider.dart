import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:media_kit/media_kit.dart';

import '../models/stream_model.dart';

class PlayerState {
  final StreamModel? stream;
  final bool playing;
  final bool buffering;

  const PlayerState({
    this.stream,
    this.playing = false,
    this.buffering = false,
  });

  PlayerState copyWith({
    StreamModel? stream,
    bool? playing,
    bool? buffering,
  }) {
    return PlayerState(
      stream: stream ?? this.stream,
      playing: playing ?? this.playing,
      buffering: buffering ?? this.buffering,
    );
  }
}

final playerControllerProvider =
    NotifierProvider<PlayerController, PlayerState>(
  PlayerController.new,
);

class PlayerController extends Notifier<PlayerState> {
  late final Player _player;

  @override
  PlayerState build() {
    _player = ref.read(playerEngineProvider);

    _player.stream.playing.listen(
      (v) => state = state.copyWith(playing: v),
    );

    _player.stream.buffering.listen(
      (v) => state = state.copyWith(buffering: v),
    );

    return const PlayerState();
  }

  void play(StreamModel stream, { bool isFullscreen = false }) {
    if (state.stream?.url == stream.url) return;

    _player.open(Media(stream.url));
    state = state.copyWith(stream: stream);
  }

  void toggle() {
    state.playing ? _player.pause() : _player.play();
  }

  Player get player => _player;
}

final playerEngineProvider = Provider<Player>((ref) {
  final player = Player();

  ref.onDispose(player.dispose);
  return player;
});
