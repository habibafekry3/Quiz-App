import 'package:flutter/material.dart';

class AnswerItemModel {
  final String title;
  final IconData icon;
  final VoidCallback onPressed;

  AnswerItemModel({
    required this.title,
    required this.onPressed,
    this.icon = Icons.add,
  });
}
