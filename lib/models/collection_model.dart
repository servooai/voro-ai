import 'package:flutter/material.dart';
import 'package:voro_ai/core/constants/app_enums.dart';

class CollectionModel {
  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final CollectionType type;
  final List<String> items;
  final String? coverImageId;
  final DateTime createdAt;

  const CollectionModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.type,
    this.items = const [],
    this.coverImageId,
    required this.createdAt,
  });

  int get itemCount => items.length;

  CollectionModel copyWith({
    String? id,
    String? name,
    IconData? icon,
    Color? color,
    CollectionType? type,
    List<String>? items,
    String? coverImageId,
    DateTime? createdAt,
  }) {
    return CollectionModel(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      type: type ?? this.type,
      items: items ?? this.items,
      coverImageId: coverImageId ?? this.coverImageId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}




