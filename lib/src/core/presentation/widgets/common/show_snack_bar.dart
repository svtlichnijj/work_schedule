import 'package:flutter/material.dart';

void showSnackBar(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(text),
    duration: const Duration(seconds: 5),
  ));
}

void showSnackBarRetry(BuildContext context, String text, VoidCallback onPressed) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(text),
    duration: const Duration(seconds: 7),
    action: SnackBarAction(
      label: 'Retry',
      onPressed: onPressed,
    ),
  ));
}
