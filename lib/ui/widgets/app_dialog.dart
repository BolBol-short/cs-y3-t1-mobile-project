import 'package:flutter/material.dart';

class AppDialog extends StatelessWidget {
  const AppDialog({super.key, required this.message, required this.buttons});

  final String message;
  final List<Widget> buttons;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(content: Text(message), actions: buttons);
  }
}



// Shows a service error without the "Exception: " that Dart puts in front.
void showErrorDialog(BuildContext context, Object error) {
  showDialog<void>(
    context: context,
    builder: (context) => AppDialog(
      message: error.toString().replaceFirst('Exception: ', ''),
      buttons: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
    ),
  );
}

