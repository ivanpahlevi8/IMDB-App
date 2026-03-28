import 'package:flutter/material.dart';

class ErrorDialogWidget extends StatelessWidget {
  final String message;

  const ErrorDialogWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Error", style: TextStyle(color: Colors.redAccent)),
      content: Text(message),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text("OK", style: TextStyle(color: Colors.redAccent)),
        ),
      ],
    );
  }
}
