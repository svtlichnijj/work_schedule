import 'dart:async';

import 'package:flutter/material.dart';

void timerSnackBar({
  required BuildContext context,

  /// Main body message
  required String contentText,

  /// This method will execute after time finish. The default time is 6 seconds.
  void Function()? afterTimeExecute,

  /// default time set 6 seconds.
  int second = 6,
  void Function()? action,
  String actionLabel = 'Undo',
}) {
  bool isExecute = true;
  final snackBar = SnackBar(
    content: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          constraints: const BoxConstraints(maxHeight: 30.0),
          child: TweenAnimationBuilder(
            tween: Tween<double>(begin: 0, end: second * 1000.toDouble()),
            duration: Duration(seconds: second),
            builder: (context, double value, child) {
              return Stack(
                fit: StackFit.loose,
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 27.0,
                    width: 27.0,
                    child: CircularProgressIndicator(
                      strokeWidth: 3.0,
                      value: value / (second * 1000),
                      color: Theme.of(context).colorScheme.primary,
                      backgroundColor: Theme.of(context).colorScheme.surface,
                    ),
                  ),
                  Center(
                    child: Text(
                      (second - (value / 1000)).toInt().toString(),
                      textScaler: const TextScaler.linear(0.9),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(width: 12.0),
        Expanded(child: Text(contentText)),
      ],
    ),
    duration: Duration(seconds: second),
    action: SnackBarAction(label: actionLabel, onPressed: action ?? () {}),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);

  Timer(Duration(seconds: second), () {
    if (isExecute) afterTimeExecute ?? () {};
  });
}
