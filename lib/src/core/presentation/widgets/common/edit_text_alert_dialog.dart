import 'package:flutter/material.dart';

class EditTextAlertDialog extends StatelessWidget {
  final String title;
  final String label;
  final String textIn;
  final String cancelText;
  final String submitText;
  final Function(String text) callback;
  final bool autoClose;
  final bool processing;

  const EditTextAlertDialog({
    Key? key,
    this.title = 'Change text',
    this.label = 'Field name',
    this.textIn = '',
    this.cancelText = 'Cancel',
    this.submitText = 'Submit',
    required this.callback,
    this.autoClose = true,
    this.processing = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    TextEditingController textEditingController = TextEditingController(text: textIn);

    return AlertDialog(
      title: Text(title),
      content: TextField(
        controller: textEditingController,
        autofocus: true,
        decoration: InputDecoration(
          labelText: label,
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            callback(textIn);
            Navigator.pop(context, textIn);
          },
          child: Text(cancelText),
        ),
        TextButton(
          onPressed: () {
            callback(textEditingController.text);
            if (autoClose) Navigator.pop(context, textEditingController.text);
          },
          child: processing
              ? const SizedBox.square(dimension: 30.0, child: CircularProgressIndicator())
              : Text(submitText),
        ),
      ],
    );
  }
}
