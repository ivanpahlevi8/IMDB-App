import 'package:imdb_apps/features/upcoming_movie_country/data/model/item_movie_model.dart';
import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/upcoming_movie_entity.dart';

class UpcomingMovieModel extends UpcomingMovieEntity {
  UpcomingMovieModel({
    required super.date,
    required super.titles,
  });

  factory UpcomingMovieModel.fromJson(Map<String, dynamic> json) {
    // create list json of item movie
    List<ItemMovieModel> allitemMovie =
        ((json['titles'] ?? []) as List<dynamic>).map((item) {
      return ItemMovieModel.fromJson(item);
    }).toList();

    return UpcomingMovieModel(
      date: json['date'],
      titles: allitemMovie,
    );
  }
}
