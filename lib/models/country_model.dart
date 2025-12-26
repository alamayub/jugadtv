import 'package:flutter/foundation.dart';

@immutable
class CountryModel {
  final String name;
  final String code;
  final List<String> languages;
  final String flag;
  const CountryModel({
    required this.name,
    required this.code,
    required this.languages,
    required this.flag,
  });

  CountryModel copyWith({
    String? name,
    String? code,
    List<String>? languages,
    String? flag,
  }) {
    return CountryModel(
      name: name ?? this.name,
      code: code ?? this.code,
      languages: languages ?? this.languages,
      flag: flag ?? this.flag,
    );
  }

  factory CountryModel.fromMap(Map<String, dynamic> map) {
    return CountryModel(
      name: map['name'] as String,
      code: map['code'] as String,
      languages:
          (map['languages'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
      flag: map['flag'] as String,
    );
  }

  @override
  String toString() =>
      'Country(name: $name, code: $code, languages: $languages, flag: $flag)';

  @override
  bool operator ==(covariant CountryModel other) {
    if (identical(this, other)) return true;

    return other.name == name &&
        other.code == code &&
        listEquals(other.languages, languages) &&
        other.flag == flag;
  }

  @override
  int get hashCode =>
      name.hashCode ^ code.hashCode ^ languages.hashCode ^ flag.hashCode;
}
