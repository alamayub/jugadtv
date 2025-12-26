import 'package:flutter/foundation.dart';

@immutable
class CategoryModel {
  final String id;
  final String name;
  final String description;
  const CategoryModel({
    required this.id,
    required this.name,
    required this.description,
  });

  CategoryModel copyWith({String? id, String? name, String? description}) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
    );
  }

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
    );
  }

  @override
  String toString() =>
      'Category(id: $id, name: $name, description: $description)';

  @override
  bool operator ==(covariant CategoryModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.description == description;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ description.hashCode;
}
