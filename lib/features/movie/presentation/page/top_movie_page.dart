import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imdb_apps/features/movie/presentation/async_ui_extension.dart';
import 'package:imdb_apps/features/movie/presentation/controller/box_movie_controller.dart';
import 'package:imdb_apps/features/movie/presentation/controller/insert_movie_local_controller.dart';
import 'package:imdb_apps/features/movie/presentation/controller/popular_movie_controller.dart';
import 'package:imdb_apps/features/movie/presentation/controller/top_movie_controller.dart';
import 'package:imdb_apps/features/movie/presentation/widget/movie_card.dart';

class TopMoviePage extends ConsumerStatefulWidget {
  const TopMoviePage({super.key});

  @override
  ConsumerState<TopMoviePage> createState() => _TopMoviePageState();
}

class _TopMoviePageState extends ConsumerState<TopMoviePage> {
  @override
  Widget build(BuildContext context) {
    final topMovie = ref.watch(topMovieProvider);
    final popularMovie = ref.watch(popularMovieProvider);
    final boxMovie = ref.watch(boxMovieProvider);

    // provider for inserting movie to local database
    ref.listen(
      insertMovieLocalProvider,
      (previous, next) {
        // Only show dialog if previous state was loading and now it's data
        if ((previous is AsyncLoading &&
                next is AsyncData &&
                next.value != null) ||
            next is AsyncLoading) {
          next.onInsertMovie(context, ref);
        }
      },
    );
    return Stack(children: [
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
        child: Container(
          padding: EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Top Movies",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
                const SizedBox(
                  height: 4,
                ),
                topMovie.when(
                  data: (data) {
                    return SizedBox(
                      height: 350,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: data.allMovies.length,
                          itemBuilder: (context, index) {
                            final item = data.allMovies[index];
                            return MovieCard(
                              movieEntities: item,
                            );
                          }),
                    );
                  },
                  error: (error, _) => Center(
                    child: Text('Error: ${error.toString()}'),
                  ),
                  loading: () => SizedBox(
                    height: 350,
                    child: Center(
                        child: CircularProgressIndicator(
                      color: Colors.white,
                    )),
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Text(
                  "Popular Movies",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
                const SizedBox(
                  height: 4,
                ),
                popularMovie.when(
                  data: (data) {
                    return SizedBox(
                      height: 350,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: data.allMovies.length,
                          itemBuilder: (context, index) {
                            final item = data.allMovies[index];
                            return MovieCard(
                              movieEntities: item,
                            );
                          }),
                    );
                  },
                  error: (error, _) => Center(
                    child: Text('Error: ${error.toString()}'),
                  ),
                  loading: () => SizedBox(
                    height: 350,
                    child: Center(
                        child: CircularProgressIndicator(
                      color: Colors.white,
                    )),
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Text(
                  "Box US Movies",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
                const SizedBox(
                  height: 4,
                ),
                boxMovie.when(
                  data: (data) {
                    return SizedBox(
                      height: 350,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: data.allMovies.length,
                          itemBuilder: (context, index) {
                            final item = data.allMovies[index];
                            return MovieCard(
                              movieEntities: item,
                            );
                          }),
                    );
                  },
                  error: (error, _) => Center(
                    child: Text('Error: ${error.toString()}'),
                  ),
                  loading: () => SizedBox(
                    height: 350,
                    child: Center(
                        child: CircularProgressIndicator(
                      color: Colors.white,
                    )),
                  ),
                ),
              ],
            ),
          ),
        ),
      )
    ]);
  }
}
