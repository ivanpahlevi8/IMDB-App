import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/features/search/data/model/item_list_search_model.dart';

abstract class SearchMovieRemoteDatasource {
  Future<ItemListSearchModel> getMovie({
    String? primaryTitle,
    String? originalTitle,
    String? genre,
    bool? isAdult,
    double? averageRatingFrom,
    double? averageRatingTo,
    int? numVotesFrom,
    int? numVotesTo,
    int? startYearFrom,
    int? startYearTo,
    String? countriesOfOrigin,
    String? spokenLanguages,
  });
}

class SearchMovieRemoteDatasourceImpl implements SearchMovieRemoteDatasource {
  // create instance of dio
  final Dio dio;

  const SearchMovieRemoteDatasourceImpl({required this.dio});

  Future<ItemListSearchModel> getMovie({
    String? primaryTitle,
    String? originalTitle,
    String? genre,
    bool? isAdult,
    double? averageRatingFrom,
    double? averageRatingTo,
    int? numVotesFrom,
    int? numVotesTo,
    int? startYearFrom,
    int? startYearTo,
    String? countriesOfOrigin,
    String? spokenLanguages,
  }) async {
    // create quert parameter
    Map<String, dynamic> queryParam = {
      'originalTitleAutocomplete': originalTitle,
      'primaryTitleAutocomplete': primaryTitle,
      'type': 'movie',
      'genre': genre,
      'isAdult': isAdult,
      'averageRatingFrom': averageRatingFrom,
      'averageRatingTo': averageRatingTo,
      'numVotesFrom': numVotesFrom,
      'numVotesTo': numVotesTo,
      'rows': 25,
      'startYearFrom': startYearFrom,
      'startYearTo': startYearTo,
      'countriesOfOrigin': countriesOfOrigin,
      'spokenLanguages': spokenLanguages,
      'sortOrder': 'Asc',
      'sortField': 'id',
    };

    queryParam.removeWhere((key, value) => value == null);

    queryParam.forEach((key, value) {
      queryParam[key] = value.toString();
    });

    print("Query Parameters: $queryParam");

    Uri finalUri =
        Uri.https("imdb236.p.rapidapi.com", "/api/imdb/search", queryParam);

    // do dio request
    final response = await dio.get(
      finalUri.toString(),
      options: Options(headers: {
        "X-RapidAPI-Host": "imdb236.p.rapidapi.com",
        "x-rapidapi-key": "68498b1b29msh52a91a8d5f81371p16a17djsne3c8c787fd18",
      }),
    );

    // check for response
    if (response.statusCode == 200) {
      return ItemListSearchModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
