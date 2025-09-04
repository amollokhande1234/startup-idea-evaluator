import 'package:flutter/material.dart';

void customSnackBar(BuildContext context, String title, Color color) {
  final snackBar = SnackBar(
    content: Text(
      title,
      style: const TextStyle(color: Colors.white, fontSize: 16),
    ),
    backgroundColor: color,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    duration: const Duration(seconds: 2),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
