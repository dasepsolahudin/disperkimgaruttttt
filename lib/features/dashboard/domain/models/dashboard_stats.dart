import 'package:flutter/material.dart';

class DashboardStats {
  final String title;
  final String value;
  final String change;
  final String changeLabel;
  final IconData icon;
  final bool isPositive;

  DashboardStats({
    required this.title,
    required this.value,
    required this.change,
    required this.changeLabel,
    required this.icon,
    required this.isPositive,
  });
}
