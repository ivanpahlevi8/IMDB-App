import 'package:imdb_apps/features/upcoming_movie_country/data/model/upcoming_movie_model.dart';
import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/upcoming_movie_list_entitiy.dart';

class UpcomingMovieListModel extends UpcomingMovieListEntitiy {
  UpcomingMovieListModel({
    required super.allUpcomingMovie,
  });

  factory UpcomingMovieListModel.fromJson(List<dynamic> json) {
    List<UpcomingMovieModel> allUpcomingMovie = json.map((item) {
      return UpcomingMovieModel.fromJson(item);
    }).toList();

    return UpcomingMovieListModel(allUpcomingMovie: allUpcomingMovie);
  }
}
