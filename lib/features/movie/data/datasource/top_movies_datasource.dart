import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/features/movie/data/model/movie_list_model.dart';

abstract class TopMoviesDatasource {
  Future<MovieListModel> getTopMovies();
  Future<MovieListModel> getUsBoxMovies();
  Future<MovieListModel> getPopularMovies();
}

class TopMoviesDatasourceImpl implements TopMoviesDatasource {
  // create dio instance
  final Dio dio;

  const TopMoviesDatasourceImpl({required this.dio});

  @override
  Future<MovieListModel> getTopMovies() async {
    // do dio request
    final response =
        await dio.get("https://imdb236.p.rapidapi.com/api/imdb/top250-movies",
            options: Options(headers: {
              "X-RapidAPI-Host": "imdb236.p.rapidapi.com",
              "x-rapidapi-key":
                  "68498b1b29msh52a91a8d5f81371p16a17djsne3c8c787fd18",
            }));

    // check for response
    if (response.statusCode == 200) {
      return MovieListModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<MovieListModel> getUsBoxMovies() async {
    // do request
    final response =
        await dio.get("https://imdb236.p.rapidapi.com/api/imdb/top-box-office",
            options: Options(headers: {
              "X-RapidAPI-Host": "imdb236.p.rapidapi.com",
              "x-rapidapi-key":
                  "68498b1b29msh52a91a8d5f81371p16a17djsne3c8c787fd18",
            }));

    // check for response
    if (response.statusCode == 200) {
      return MovieListModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<MovieListModel> getPopularMovies() async {
    // do request
    final response = await dio.get(
        "https://imdb236.p.rapidapi.com/api/imdb/most-popular-movies",
        options: Options(headers: {
          "X-RapidAPI-Host": "imdb236.p.rapidapi.com",
          "x-rapidapi-key":
              "68498b1b29msh52a91a8d5f81371p16a17djsne3c8c787fd18",
        }));

    // check for response
    if (response.statusCode == 200) {
      return MovieListModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
