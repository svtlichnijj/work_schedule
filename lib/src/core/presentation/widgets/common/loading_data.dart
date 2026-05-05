import 'package:flutter/material.dart';

Widget loadingData() {
  return const Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        CircularProgressIndicator(),
        Text(
          'Loading...',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
        )
      ],
    ),
  );
}
