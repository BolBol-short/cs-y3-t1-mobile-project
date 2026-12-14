import 'package:flutter/material.dart';

import '../app_colors.dart';
import 'app_button.dart';

class AppDialog extends StatelessWidget {
  const AppDialog({super.key, required this.message, this.detail, required this.buttons});

  final String message;
  final String? detail; // a smaller line under the message
  final List<Widget> buttons;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.indigo),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min, // only as tall as the text
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(message, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          if (detail != null) ...[
            const SizedBox(height: 8),
            Text(detail!, style: const TextStyle(fontSize: 15)),
          ],
        ],
      ),
      actions: buttons,
    );
  }
}



// Shows a service error without the "Exception: " that Dart puts in front.
void showErrorDialog(BuildContext context, Object error) {
  showDialog<void>(
    context: context,
    builder: (context) => AppDialog(
      message: error.toString().replaceFirst('Exception: ', ''),
      buttons: [
        AppButton(
          label: 'OK',
          onPressed: () => Navigator.pop(context),
          color: AppColors.butter,
          edge: AppColors.butterDark,
        ),
      ],
    ),
  );
}

