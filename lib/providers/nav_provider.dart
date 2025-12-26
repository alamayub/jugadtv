import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';

import '../widgets/categories_list_widget.dart';
import '../widgets/channels_widget.dart';
import '../widgets/streams_list_widget.dart';

final currentSelectedIndexProvider = StateProvider<int>((_) => 0);
final navBodyProvider = Provider<List<Widget>>(
  (_) => const [
    CategoriesListWidget(),
    ChannelsWidget(key: ValueKey(false)),
    StreamsListWidget(),
  ],
);

final maps = {
  "channels": [
    {
      "id": "002RadioTV.do",
      "name": "002 Radio TV",
      "alt_names": [],
      "network": null,
      "owners": [],
      "country": "DO",
      "categories": ["general"],
      "is_nsfw": false,
      "launched": null,
      "closed": null,
      "replaced_by": null,
      "website": "https://www.002radio.com/",
    },
    {
      "id": "0TV.dk",
      "name": "0-TV",
      "alt_names": [],
      "network": null,
      "owners": [],
      "country": "DK",
      "categories": ["general"],
      "is_nsfw": false,
      "launched": null,
      "closed": null,
      "replaced_by": null,
      "website": "https://0-tv.dk/",
    },
  ],
  "feeds": [
    {
      "channel": "002RadioTV.do",
      "id": "SD",
      "name": "SD",
      "alt_names": [],
      "is_main": true,
      "broadcast_area": ["c/DO"],
      "timezones": ["America/Santo_Domingo"],
      "languages": ["spa"],
      "format": "480i",
    },
    {
      "channel": "0TV.dk",
      "id": "SD",
      "name": "SD",
      "alt_names": [],
      "is_main": true,
      "broadcast_area": ["c/DK"],
      "timezones": ["Europe/Copenhagen"],
      "languages": ["dan"],
      "format": "576i",
    },
  ],
  "logos": [
    {
      "channel": "002RadioTV.do",
      "feed": null,
      "tags": [],
      "width": 334,
      "height": 210,
      "format": "PNG",
      "url": "https://i.imgur.com/7oNe8xj.png",
    },
    {
      "channel": "0TV.dk",
      "feed": null,
      "tags": [],
      "width": 64,
      "height": 64,
      "format": "PNG",
      "url": "https://i.imgur.com/aR5q6mA.png",
    },
  ],
  "streams": [
    {
      "channel": null,
      "feed": null,
      "title": "Iman TV",
      "url":
          "https://live.relentlessinnovations.net:1936/imantv/imantv/playlist.m3u8",
      "quality": "480p",
      "user_agent": null,
      "referrer": null,
    },
    {
      "channel": null,
      "feed": null,
      "title": "Milennio TV",
      "url":
          "https://videostream.shockmedia.com.ar:19360/milenniotv/milenniotv.m3u8",
      "quality": "720p",
      "user_agent": null,
      "referrer": null,
    },
  ],
  "guides": [
    {
      "channel": "Channel9.il",
      "feed": "SD",
      "site": "9tv.co.il",
      "site_id": "#",
      "site_name": "9 канал",
      "lang": "ru",
    },
    {
      "channel": null,
      "feed": null,
      "site": "abc.net.au",
      "site_id": "Adelaide#7",
      "site_name": "7",
      "lang": "en",
    },
  ],
  "categories": [
    {
      "id": "auto",
      "name": "Auto",
      "description":
          "Programming related to cars, motorcycles, and other automobiles",
    },
    {
      "id": "animation",
      "name": "Animation",
      "description": "Programming is mostly 2D or 3D animation",
    },
  ],
  "languages": [
    {"code": "aaa", "name": "Ghotuo"},
    {"code": "aab", "name": "Alumu-Tesu"},
  ],
  "countries": [
    {
      "name": "Afghanistan",
      "code": "AF",
      "languages": ["pus", "prd", "tuk"],
      "flag": "🇦🇫",
    },
    {
      "name": "Aland",
      "code": "AX",
      "languages": ["swe"],
      "flag": "🇦🇽",
    },
  ],
};
