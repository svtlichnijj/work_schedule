import 'package:flutter/material.dart';

class ActionYesNoIndexAlertDialog extends StatelessWidget {
  final String? title;
  final String? content;
  final String falseText;
  final String trueText;
  final Function(bool isTrue) callback;
  final bool autoClose;
  final bool processing;

  const ActionYesNoIndexAlertDialog({
    Key? key,
    this.title = 'Are you sure?',
    this.content,
    this.falseText = 'Cancel',
    this.trueText = 'OK',
    required this.callback,
    this.autoClose = true,
    this.processing = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: title != null ? Text(title!) : null,
      content: content != null ? Text(content!) : null,
      actions: <Widget>[
        TextButton(
          onPressed: () {
            callback(false);
            Navigator.pop(context, false);
          },
          child: Text(falseText),
        ),
        SizedBox(
          height: 51,
          child: TextButton(
            onPressed: () {
              callback(true);
              if (autoClose) Navigator.pop(context, true);
            },
            child: processing ? const CircularProgressIndicator() : Text(trueText),
          ),
        ),
      ],
    );
  }
}
