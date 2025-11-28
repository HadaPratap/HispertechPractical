import 'package:flutter/material.dart';

import '../../core/constants/ui_strings.dart';

Future<void> showErrorDialog(BuildContext context, String message) async {
  return showDialog<void>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text(UiStrings.errorTitle),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(UiStrings.okButton),
          ),
        ],
      );
    },
  );
}


