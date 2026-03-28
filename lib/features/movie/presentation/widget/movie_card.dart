import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_entities.dart';
import 'package:imdb_apps/features/movie/presentation/controller/insert_movie_local_controller.dart';

class MovieCard extends ConsumerWidget {
  final MovieEntities movieEntities;

  const MovieCard({
    super.key,
    required this.movieEntities,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Opacity(
      opacity: 0.9,
      child: Container(
        padding: EdgeInsets.all(4),
        height: 350,
        width: 230,
        margin: EdgeInsets.only(left: 12, top: 10, right: 12, bottom: 10),
        decoration: BoxDecoration(
          color: Colors.black45,
          image: DecorationImage(
            image: NetworkImage(movieEntities.primaryImage),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5), // Shadow color
              blurRadius: 8,
              offset: Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                    onPressed: () {
                      //print("🟢 Button clicked!"); // Debugging log
                      // save to local
                      ref
                          .read(insertMovieLocalProvider.notifier)
                          .addMovieRecord(movieEntities);
                    },
                    child: Text(
                      "Save to local",
                      style: TextStyle(color: Colors.redAccent),
                    ))
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.star,
                      color: Colors.yellowAccent,
                    ),
                    const SizedBox(
                      width: 4,
                    ),
                    Text(
                      "${movieEntities.averageRating}",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
                TextButton(
                    onPressed: () {
                      GoRouter.of(context).push(Uri(
                              path: "/detail",
                              queryParameters: {'id': movieEntities.movieId})
                          .toString());
                    },
                    child: Text(
                      "More Info...",
                      style: TextStyle(color: Colors.redAccent),
                    ))
              ],
            )
          ],
        ),
      ),
    );
  }
}
