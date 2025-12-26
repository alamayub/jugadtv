import 'package:flutter/foundation.dart';

@immutable
class LanguageModel {
  final String code;
  final String name;
  const LanguageModel({required this.code, required this.name});

  LanguageModel copyWith({String? code, String? name}) {
    return LanguageModel(code: code ?? this.code, name: name ?? this.name);
  }

  factory LanguageModel.fromMap(Map<String, dynamic> map) {
    return LanguageModel(code: map['code'] as String, name: map['name'] as String);
  }

  @override
  String toString() => 'Language(code: $code, name: $name)';

  @override
  bool operator ==(covariant LanguageModel other) {
    if (identical(this, other)) return true;

    return other.code == code && other.name == name;
  }

  @override
  int get hashCode => code.hashCode ^ name.hashCode;
}
