class Channel {
  final String id;
  final String name;
  final List<String> categories;
  final String? logo;
  final String? country;
  final List<String> languages;

  Channel({
    required this.id,
    required this.name,
    required this.categories,
    this.logo,
    this.country,
    required this.languages,
  });

  factory Channel.fromJson(Map<String, dynamic> json) {
    return Channel(
      id: json['id'],
      name: json['name'],
      categories: List<String>.from(json['categories'] ?? []),
      logo: json['logo'],
      country: json['country'],
      languages: List<String>.from(json['languages'] ?? []),
    );
  }
}
