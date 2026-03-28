import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_entities.dart';
import 'package:imdb_apps/features/series/presentation/async_ui_extension.dart';
import 'package:imdb_apps/features/series/presentation/provider/add_series_local_provider.dart';
import 'package:imdb_apps/features/series/presentation/provider/popular_series_provider.dart';
import 'package:imdb_apps/features/series/presentation/provider/top_series_provider.dart';
import 'package:imdb_apps/features/series/presentation/widget/serie_card_widget.dart';

class SeriesPage extends ConsumerStatefulWidget {
  const SeriesPage({super.key});

  @override
  ConsumerState<SeriesPage> createState() => _SeriesPageState();
}

class _SeriesPageState extends ConsumerState<SeriesPage> {
  @override
  Widget build(BuildContext context) {
    ref.listen(
      addSeriesLocalProvider,
      (previous, next) {
        // Only show dialog if previous state was loading and now it's data
        if ((previous is AsyncLoading &&
                next is AsyncData &&
                next.value != null) ||
            next is AsyncLoading) {
          next.onInsertSerie(context, ref);
        }
      },
    );

    final topSeries = ref.watch(topSeriesProvider);
    final popularSeries = ref.watch(popularSeriesProvider);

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
                  "Top Series",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
                const SizedBox(
                  height: 4,
                ),
                topSeries.when(
                  data: (data) {
                    return SizedBox(
                      height: 350,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: data.allSeries.length,
                          itemBuilder: (context, index) {
                            final item = data.allSeries[index];
                            return SerieCardWidget(
                              title: item.primaryTitle,
                              rating: item.averageRating,
                              movieImage: item.primaryImage,
                              id: item.movieId,
                              saveItem: () {
                                // create serie entities
                                SerieEntities serieEntities = SerieEntities(
                                  movieId: item.movieId,
                                  imdbUrl: item.imdbUrl,
                                  primaryTitle: item.primaryTitle,
                                  originalTitle: item.originalTitle,
                                  type: item.type,
                                  description: item.description,
                                  primaryImage: item.primaryImage,
                                  contentRating: item.contentRating,
                                  startYear: item.startYear,
                                  endYear: item.endYear,
                                  releaseDate: item.releaseDate,
                                  interests: item.interests,
                                  countriesOfOrigins: item.countriesOfOrigins,
                                  extenalLinks: item.extenalLinks,
                                  spokenLanguages: item.spokenLanguages,
                                  filmingLocations: item.filmingLocations,
                                  productionCompanies: item.productionCompanies,
                                  budget: item.budget,
                                  grossWorldWide: item.grossWorldWide,
                                  genres: item.genres,
                                  isAdult: item.isAdult,
                                  runTimeMinute: item.runTimeMinute,
                                  averageRating: item.averageRating,
                                  numVote: item.numVote,
                                );
                                ref
                                    .read(addSeriesLocalProvider.notifier)
                                    .insertData(seriesEntites: serieEntities);
                              },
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
                  "Popular Series",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
                const SizedBox(
                  height: 4,
                ),
                popularSeries.when(
                  data: (data) {
                    return SizedBox(
                      height: 350,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: data.allSeries.length,
                          itemBuilder: (context, index) {
                            final item = data.allSeries[index];
                            return SerieCardWidget(
                              title: item.primaryTitle,
                              rating: item.averageRating,
                              movieImage: item.primaryImage,
                              id: item.movieId,
                              saveItem: () {
                                // create serie entities
                                SerieEntities serieEntities = SerieEntities(
                                  movieId: item.movieId,
                                  imdbUrl: item.imdbUrl,
                                  primaryTitle: item.primaryTitle,
                                  originalTitle: item.originalTitle,
                                  type: item.type,
                                  description: item.description,
                                  primaryImage: item.primaryImage,
                                  contentRating: item.contentRating,
                                  startYear: item.startYear,
                                  endYear: item.endYear,
                                  releaseDate: item.releaseDate,
                                  interests: item.interests,
                                  countriesOfOrigins: item.countriesOfOrigins,
                                  extenalLinks: item.extenalLinks,
                                  spokenLanguages: item.spokenLanguages,
                                  filmingLocations: item.filmingLocations,
                                  productionCompanies: item.productionCompanies,
                                  budget: item.budget,
                                  grossWorldWide: item.grossWorldWide,
                                  genres: item.genres,
                                  isAdult: item.isAdult,
                                  runTimeMinute: item.runTimeMinute,
                                  averageRating: item.averageRating,
                                  numVote: item.numVote,
                                );
                                ref
                                    .read(addSeriesLocalProvider.notifier)
                                    .insertData(seriesEntites: serieEntities);
                              },
                            );
                          }),
                    );
                  },
                  error: (error, _) => SizedBox(
                    height: 350,
                    child: Center(
                      child: Text('Error: ${error.toString()}'),
                    ),
                  ),
                  loading: () => Center(
                      child: const Center(
                          child: CircularProgressIndicator(
                    color: Colors.white,
                  ))),
                ),
              ],
            ),
          ),
        ),
      )
    ]);
  }
}
