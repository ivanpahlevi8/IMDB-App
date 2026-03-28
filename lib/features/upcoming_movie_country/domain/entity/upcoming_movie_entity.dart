import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/item_movie_entitiy.dart';

class UpcomingMovieEntity {
  final String date;
  final List<ItemMovieEntitiy> titles;

  const UpcomingMovieEntity({
    required this.date,
    required this.titles,
  });
}
