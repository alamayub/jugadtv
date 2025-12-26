import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/channel.dart';
import '../models/stream.dart';

class IPTVApi {
  static const channelsUrl =
      'https://iptv-org.github.io/api/channels.json';
  static const streamsUrl =
      'https://iptv-org.github.io/api/streams.json';

  static Future<List<Channel>> fetchChannels() async {
    final res = await http.get(Uri.parse(channelsUrl));
    final List data = jsonDecode(res.body);
    return data.map((e) => Channel.fromJson(e)).toList();
  }

  static Future<List<StreamItem>> fetchStreams(String channelId) async {
    final res = await http.get(Uri.parse(streamsUrl));
    final List data = jsonDecode(res.body);
    return data
        .where((s) => s['channel'] == channelId)
        .map<StreamItem>((s) => StreamItem.fromJson(s))
        .toList()
      ..sort((a, b) => b.pixels.compareTo(a.pixels));
  }
}
