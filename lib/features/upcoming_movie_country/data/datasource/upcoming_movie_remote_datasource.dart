import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/features/upcoming_movie_country/data/model/upcoming_movie_list_model.dart';

abstract class UpcomingMovieRemoteDatasource {
  Future<UpcomingMovieListModel> getUpcomingMovies({
    required String nationId,
  });
}

class UpcomingMovieRemoteDatasourceImpl
    implements UpcomingMovieRemoteDatasource {
  // create insrance for dio
  final Dio dio;

  const UpcomingMovieRemoteDatasourceImpl({required this.dio});

  @override
  Future<UpcomingMovieListModel> getUpcomingMovies(
      {required String nationId}) async {
    // create query param
    Map<String, String> queryParam = {
      'countryCode': nationId,
      'type': 'MOVIE',
    };

    Uri finalUri = Uri.https(
        "imdb236.p.rapidapi.com", "/api/imdb/upcoming-releases", queryParam);

    final response = await dio.get(
      finalUri.toString(),
      options: Options(headers: {
        "X-RapidAPI-Host": "imdb236.p.rapidapi.com",
        "x-rapidapi-key": "68498b1b29msh52a91a8d5f81371p16a17djsne3c8c787fd18",
      }),
    );

    if (response.statusCode == 200) {
      return UpcomingMovieListModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
