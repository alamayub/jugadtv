import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/channel.dart';

class ChannelTile extends StatelessWidget {
  final Channel channel;
  final VoidCallback onTap;
  const ChannelTile({super.key, required this.channel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: channel.logo != null
          ? CachedNetworkImage(
              imageUrl: channel.logo!,
              width: 40,
              errorWidget: (_, _, _) => const Icon(Icons.tv),
            )
          : const Icon(Icons.tv),
      title: Text(channel.name),
      onTap: onTap,
    );
  }
}
