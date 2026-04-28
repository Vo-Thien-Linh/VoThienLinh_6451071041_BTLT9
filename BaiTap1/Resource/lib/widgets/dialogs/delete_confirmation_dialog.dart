import 'package:flutter/material.dart';
import 'package:baitap1/utils/constants.dart';

class DeleteConfirmationDialog extends StatelessWidget {
  final VoidCallback onConfirm;

  const DeleteConfirmationDialog({super.key, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppConstants.deleteTaskTitle),
      content: const Text(AppConstants.confirmDeleteMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(AppConstants.cancelButtonLabel),
        ),
        ElevatedButton(
          onPressed: () {
            onConfirm();
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text(AppConstants.taskDeletedMessage)),
            );
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          child: const Text(AppConstants.deleteButtonLabel),
        ),
      ],
    );
  }
}
