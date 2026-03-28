import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imdb_apps/features/movie/presentation/widget/loading_dialog_widget.dart';
import 'package:imdb_apps/features/series/presentation/provider/top_serie_local_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

void showErrorDialog(BuildContext context, String message) {
  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return LoadingDialogWidget(
            message: message,
          );
        },
      );
    },
  );
}

extension InserLocalSerieExtension on AsyncValue<String?> {
  void onInsertSerie(BuildContext context, WidgetRef ref) {
    when(
      data: (data) {
        //print("✅ Data inserted successfully");
        // pop loading dialog
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }

        // show success dialog
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Success"),
              content: Text("The record has been successfully inserted."),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Close success dialog
                  },
                  child: Text("OK"),
                ),
              ],
            );
          },
        );

        ref.invalidate(topSerieLocalProviderProvider);
      },
      error: (e, _) {
        //print("❌ Error occurred: $e");
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }

        // Show error message
        showErrorDialog(context, "Failed to insert data movie to local...");
      },
      loading: () {
        //print("🔄 Showing Loading Dialog...");
        showDialog(
          context: context,
          barrierDismissible: false, // Prevent user from closing
          builder: (context) => const LoadingDialogWidget(
            message: "Inserting Movie...",
          ),
        );
      },
    );
  }
}

extension DeleteLocalSerieExtension on AsyncValue<String?> {
  void onDeleteSerie(BuildContext context, WidgetRef ref) {
    when(
      data: (data) {
        //print("✅ Data inserted successfully");
        // pop loading dialog
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }

        // show success dialog
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Success"),
              content: Text("The record has been successfully deleted."),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Close success dialog

                    // pop to list of all serie
                    Navigator.of(context).pop();

                    ref.invalidate(topSerieLocalProviderProvider);
                  },
                  child: Text("OK"),
                ),
              ],
            );
          },
        );
      },
      error: (e, _) {
        //print("❌ Error occurred: $e");
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }

        // Show error message
        showErrorDialog(context, "Failed to delete data movie to local...");
      },
      loading: () {
        //print("🔄 Showing Loading Dialog...");
        showDialog(
          context: context,
          barrierDismissible: false, // Prevent user from closing
          builder: (context) => const LoadingDialogWidget(
            message: "Deleting Movie...",
          ),
        );
      },
    );
  }
}
