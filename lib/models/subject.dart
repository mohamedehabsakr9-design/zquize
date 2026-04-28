import 'package:flutter/material.dart';

class Subject {
  final String id;
  final String name;
  final String emoji;
  final Color color;
  final Color colorEnd;

  const Subject({
    required this.id,
    required this.name,
    required this.emoji,
    required this.color,
    required this.colorEnd,
  });
}
