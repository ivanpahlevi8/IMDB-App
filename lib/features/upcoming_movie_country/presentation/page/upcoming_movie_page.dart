import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/item_movie_entitiy.dart';
import 'package:imdb_apps/features/upcoming_movie_country/presentation/provider/upcoming_movie_provider.dart';
import 'package:imdb_apps/features/upcoming_movie_country/presentation/widget/movie_timeline_tile_widget.dart';

class UpcomingMoviePage extends ConsumerStatefulWidget {
  final String nationId;
  const UpcomingMoviePage({
    super.key,
    required this.nationId,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _UpcomingMoviePageState();
}

class _UpcomingMoviePageState extends ConsumerState<UpcomingMoviePage> {
  void initState() {
    super.initState();

    Future.microtask(() {
      ref
          .read(upcomingMovieProviderProvider.notifier)
          .getData(nationId: widget.nationId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final dataUpcoming = ref.watch(upcomingMovieProviderProvider);
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text("Upcoming Movie"),
        centerTitle: true,
      ),
      body: Stack(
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
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                children: [
                  Expanded(
                    child: dataUpcoming.when(data: (data) {
                      // get combined data
                      List<ItemMovieEntitiy> allMovie = [];

                      for (int i = 0; i < data.allUpcomingMovie.length; i++) {
                        allMovie.addAll(data.allUpcomingMovie[i].titles);
                      }

                      return ListView.builder(
                        itemCount: allMovie.length,
                        itemBuilder: (context, index) {
                          ItemMovieEntitiy getItemMovie = allMovie[index];
                          return MovieTimelineTileWidget(
                              itemMovie: getItemMovie);
                        },
                      );
                    }, error: (error, stackTrace) {
                      return Center(
                        child: Text("Error happen : ${error.toString()}"),
                      );
                    }, loading: () {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
