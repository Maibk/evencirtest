import 'package:flutter/material.dart';

class Workout {
  final String id;
  final String type;
  final String name;
  final String duration;
  final Color categoryColor;
  final IconData icon;

  Workout({required this.id, required this.type, required this.name, required this.duration, required this.categoryColor, required this.icon});
}
