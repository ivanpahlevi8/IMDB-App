import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_entities.dart';
import 'package:imdb_apps/features/series/presentation/async_ui_extension.dart';
import 'package:imdb_apps/features/series/presentation/provider/delete_series_local_provider.dart';

class LocalSerieDetailPage extends ConsumerStatefulWidget {
  final SerieEntities serieEntities;
  const LocalSerieDetailPage({
    super.key,
    required this.serieEntities,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _LocalSerieDetailPageState();
}

class _LocalSerieDetailPageState extends ConsumerState<LocalSerieDetailPage> {
  @override
  Widget build(BuildContext context) {
    ref.listen(
      deleteSeriesLocalProvider,
      (previous, next) {
        // Only show dialog if previous state was loading and now it's data
        if ((previous is AsyncLoading &&
                next is AsyncData &&
                next.value != null) ||
            next is AsyncLoading) {
          next.onDeleteSerie(context, ref);
        }
      },
    );

    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(
            "Detail Serie",
            style: TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          backgroundColor: Colors.transparent,
          centerTitle: true,
        ),
        body: Stack(children: [
          Opacity(
            opacity: 0.7,
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/background.jpg"),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                    child: SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 12,
                        ),
                        height: 450,
                        decoration: BoxDecoration(
                            image: DecorationImage(
                                image: FileImage(
                                    File(widget.serieEntities.primaryImage)),
                                fit: BoxFit.cover),
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black
                                    .withOpacity(0.5), // Shadow color
                                blurRadius: 8,
                                offset: Offset(2, 4),
                              ),
                            ]),
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withOpacity(0.5), // Shadow color
                              blurRadius: 8,
                              offset: Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 8,
                                  horizontal: 16,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      widget.serieEntities.primaryTitle,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 4,
                                    ),
                                    Divider(
                                      color: Colors.black54,
                                      thickness: 2,
                                    ),
                                    SizedBox(
                                      height: 4,
                                    ),
                                    Text(
                                      widget.serieEntities.originalTitle,
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 12,
                                    ),
                                    Text(
                                      widget.serieEntities.description,
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      textAlign: TextAlign.justify,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                )),
                TextButton(
                  onPressed: () {
                    showDeleteConfirmationDialog(context, () {
                      ref
                          .read(deleteSeriesLocalProvider.notifier)
                          .deleteLocalSerie(
                              serieId: widget.serieEntities.movieId,
                              imagePath: widget.serieEntities.primaryImage);
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 24,
                    ),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: Colors.red[400],
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.withOpacity(0.5), // Shadow color
                            blurRadius: 8,
                            offset: Offset(2, 4),
                          ),
                        ]),
                    child: Text(
                      "Delete",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ]));
  }

  Future<void> showDeleteConfirmationDialog(
      BuildContext context, Function deleteFunction) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Confirm Deletion"),
          content: Text("Are you sure you want to delete this record?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                deleteFunction();
              },
              child: Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
