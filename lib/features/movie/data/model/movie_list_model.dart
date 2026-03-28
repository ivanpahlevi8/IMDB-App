import 'package:imdb_apps/features/movie/data/model/movie_model.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_list_entities.dart';

class MovieListModel extends MovieListEntities {
  MovieListModel({required super.allMovies});

  factory MovieListModel.fromJson(List<dynamic> json) {
    List<MovieModel> allMovies = json.map((data) {
      return MovieModel.fromJson(data);
    }).toList();

    return MovieListModel(allMovies: allMovies);
  }
}
