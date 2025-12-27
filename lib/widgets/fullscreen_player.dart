import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:jugadtv/config/extensions.dart';
import '../widgets/player_widget.dart';

class FullscreenPlayer extends HookWidget {
  const FullscreenPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    useEffect(() {
      // Enter fullscreen
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

      // Optional: lock orientation
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);

      // Cleanup on dispose
      return () {
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
        SystemChrome.setPreferredOrientations(DeviceOrientation.values);
      };
    }, const []);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(child: const PlayerWidget()),
          Positioned(
            top: 8,
            right: 8,
            child: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.close),
            ),
          ),
        ],
      ),
    );
  }
}
