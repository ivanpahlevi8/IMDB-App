import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/features/series/data/models/serie_list_model.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_list_entities.dart';

abstract class TopSeriesDatasource {
  Future<SerieListEntities> getTopSeries();
  Future<SerieListEntities> getPopularSeries();
}

class TopSeriesDatasourceImpl implements TopSeriesDatasource {
  // create dio instance
  final Dio dio;

  const TopSeriesDatasourceImpl({required this.dio});
  @override
  Future<SerieListEntities> getTopSeries() async {
    // do request
    final response =
        await dio.get("https://imdb236.p.rapidapi.com/api/imdb/top250-tv",
            options: Options(headers: {
              "X-RapidAPI-Host": "imdb236.p.rapidapi.com",
              "x-rapidapi-key":
                  "68498b1b29msh52a91a8d5f81371p16a17djsne3c8c787fd18",
            }));

    // check for response
    if (response.statusCode == 200) {
      return SerieListModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<SerieListEntities> getPopularSeries() async {
    // do request
    final response =
        await dio.get("https://imdb236.p.rapidapi.com/api/imdb/most-popular-tv",
            options: Options(headers: {
              "X-RapidAPI-Host": "imdb236.p.rapidapi.com",
              "x-rapidapi-key":
                  "68498b1b29msh52a91a8d5f81371p16a17djsne3c8c787fd18",
            }));

    // check for response
    if (response.statusCode == 200) {
      return SerieListModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
