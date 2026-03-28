import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imdb_apps/features/movie/presentation/controller/top_movie_local_controller.dart';
import 'package:imdb_apps/features/movie/presentation/widget/local_movie_card.dart';

class LocalMoviePage extends ConsumerStatefulWidget {
  const LocalMoviePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LocalMoviePageState();
}

class _LocalMoviePageState extends ConsumerState<LocalMoviePage> {
  @override
  Widget build(BuildContext context) {
    // get provider for local movie
    final localMovie = ref.watch(topMovieLocalProvider);

    return Stack(
      children: [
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
            child: Column(
              // Use Column instead of SingleChildScrollView
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Downloaded Movie",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  // This makes ListView expand to fill available space
                  child: localMovie.when(
                    data: (data) {
                      final getData = data.allMovies;
                      return ListView.builder(
                        itemCount: getData.length,
                        itemBuilder: (context, index) {
                          final getItem = getData[index];
                          return LocalMovieCard(movieEntities: getItem);
                        },
                      );
                    },
                    error: (e, _) {
                      return Center(
                        child: Text("Error happen: ${e.toString()}"),
                      );
                    },
                    loading: () {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
