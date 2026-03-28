import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imdb_apps/features/movie/presentation/controller/top_movie_local_controller.dart';
import 'package:imdb_apps/features/movie/presentation/widget/loading_dialog_widget.dart';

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

extension InserLocalMovieExtension on AsyncValue<String?> {
  void onInsertMovie(BuildContext context, WidgetRef ref) {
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

        ref.invalidate(topMovieLocalProvider);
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

extension DeleteLocalMovieExtension on AsyncValue<String?> {
  void onDeleteMovie(BuildContext context, WidgetRef ref) {
    when(
      data: (data) {
        if (data != null && data.isNotEmpty) {
          // ✅ Close loading dialog first
          if (Navigator.of(context).canPop()) {
            Navigator.of(context).pop();
          }

          // ✅ Pop current page
          if (ModalRoute.of(context)?.isCurrent ?? false) {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            }
          }

          ref.invalidate(topMovieLocalProvider);
        }
      },
      error: (e, _) {
        // ✅ Close loading dialog before showing error
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }

        showErrorDialog(context, "Failed to delete data movie from local...");
      },
      loading: () {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const LoadingDialogWidget(
            message: "Deleting Movie...",
          ),
        );
      },
    );
  }
}
