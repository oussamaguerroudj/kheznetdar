// [file name]: goal_model.dart
import 'package:flutter/material.dart';

enum Priority { low, medium, high }

class Goal {
  final String id;
  final String name;
  final double targetAmount;
  final double savedAmount;
  final DateTime deadline;
  final Priority priority;
  final IconData icon;
  final Color color;

  Goal({
    required this.id,
    required this.name,
    required this.targetAmount,
    required this.savedAmount,
    required this.deadline,
    required this.priority,
    required this.icon,
    required this.color,
  });
}
