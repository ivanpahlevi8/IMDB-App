import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_entities.dart';

class LocalMovieCard extends StatelessWidget {
  final MovieEntities movieEntities;
  const LocalMovieCard({super.key, required this.movieEntities});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        GoRouter.of(context).push("/local-movie/detail", extra: movieEntities);
      },
      borderRadius: BorderRadius.circular(12), // Optional rounded edges
      splashColor: Colors.blueAccent.withOpacity(0.5), // Tap effect color
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        padding: EdgeInsets.only(right: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(width: 2, color: Colors.black87),
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: Row(
          children: [
            Container(
              height: 180,
              width: 100,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: FileImage(File(movieEntities.primaryImage)),
                    fit: BoxFit.cover),
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(6),
                    bottomLeft: Radius.circular(6)),
              ),
            ),
            const SizedBox(
              width: 8,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    movieEntities.primaryTitle,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Divider(
                    thickness: 2,
                    color: Colors.black54,
                  ),
                  Text(
                    movieEntities.originalTitle,
                  ),
                  const SizedBox(
                    height: 14,
                  ),
                  Text(
                    movieEntities.description,
                    textAlign: TextAlign.justify,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
