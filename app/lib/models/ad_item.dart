import 'package:flutter/material.dart';

class AdItem {
  final String title;
  final String subtitle;
  final int reward;
  final bool viewed;
  final IconData icon;

  const AdItem({
    required this.title,
    required this.subtitle,
    required this.reward,
    required this.viewed,
    required this.icon,
  });
}
