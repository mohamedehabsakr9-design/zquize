import 'package:flutter/material.dart';
import '../models/subject.dart';

final List<Subject> subjects = [
  const Subject(
    id: 'ai',
    name: 'Artificial Intelligence',
    emoji: '🤖',
    color: Color(0xFF6C3AFF),
    colorEnd: Color(0xFF9B59F5),
  ),
  const Subject(
    id: 'py',
    name: 'Python',
    emoji: '🐍',
    color: Color(0xFFFF6B00),
    colorEnd: Color(0xFFFFB100),
  ),
  const Subject(
    id: 'fl',
    name: 'Flutter',
    emoji: '📱',
    color: Color(0xFF00BFA5),
    colorEnd: Color(0xFF00E5CC),
  ),
  const Subject(
    id: 'cpp',
    name: 'C++',
    emoji: '⚙️',
    color: Color(0xFFFF3A8C),
    colorEnd: Color(0xFFFF6B6B),
  ),
];
