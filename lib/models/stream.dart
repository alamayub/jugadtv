class StreamItem {
  final String url;
  final String? resolution;

  StreamItem({required this.url, this.resolution});

  int get pixels {
    if (resolution == null) return 0;
    final parts = resolution!.split('x');
    return parts.length == 2 ? int.tryParse(parts[1]) ?? 0 : 0;
  }

  String get label => resolution ?? 'Auto';

  factory StreamItem.fromJson(Map<String, dynamic> json) {
    return StreamItem(
      url: json['url'],
      resolution: json['resolution'],
    );
  }
}
