import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/features/search-series/data/model/search_serie_list_model.dart';

abstract class SearchSerieRemoteDatasource {
  Future<SearchSerieListModel> searchSerie(
    String title,
    bool isPrimaryTitle,
    bool isOriginalTitle,
    String? genre,
    bool? isAdult,
    int? averageRatingFrom,
    int? averageRatingTo,
    int? numVotestFrom,
    int? numVotesTo,
    int? startYearFrom,
    int? startYearTo,
    String? countriesOfOrigin,
    String? spokenLanguages,
  );
}

class SearchSerieRemoteDatasourceImpl implements SearchSerieRemoteDatasource {
  // create instance of DIO
  final Dio dio;

  SearchSerieRemoteDatasourceImpl({required this.dio});

  @override
  Future<SearchSerieListModel> searchSerie(
    String title,
    bool isPrimaryTitle,
    bool isOriginalTitle,
    String? genre,
    bool? isAdult,
    int? averageRatingFrom,
    int? averageRatingTo,
    int? numVotestFrom,
    int? numVotesTo,
    int? startYearFrom,
    int? startYearTo,
    String? countriesOfOrigin,
    String? spokenLanguages,
  ) async {
    // create param request
    Map<String, dynamic> reqParam = {
      "originalTitleAutocomplete": isOriginalTitle ? title : null,
      "primaryTitleAutocomplete": isPrimaryTitle ? title : null,
      "type": "tvSeries",
      "genre": genre,
      "isAdult": isAdult,
      "averageRatingFrom": averageRatingFrom,
      "averageRatingTo": averageRatingTo,
      "numVotesFrom": numVotestFrom,
      "numVotesTo": numVotesTo,
      "rows": 25,
      "startYearFrom": startYearFrom,
      "startYearTo": startYearTo,
      "countriesOfOrigin": countriesOfOrigin,
      "spokenLanguages": spokenLanguages,
      "sortOrder": "ASC",
      "sortField": "id",
    };

    reqParam.removeWhere((key, value) => value == null);

    reqParam.forEach((key, value) {
      reqParam[key] = value.toString();
    });

    // create query
    Uri url = Uri.https(
      "imdb236.p.rapidapi.com",
      "/api/imdb/search",
      reqParam,
    );

    // do request
    final response = await dio.get(url.toString(),
        options: Options(headers: {
          "X-RapidAPI-Host": "imdb236.p.rapidapi.com",
          "x-rapidapi-key":
              "68498b1b29msh52a91a8d5f81371p16a17djsne3c8c787fd18",
        }));

    // check for response
    if (response.statusCode == 200) {
      return SearchSerieListModel.fromJson(response.data['results']);
    } else {
      throw ServerException();
    }
  }
}
