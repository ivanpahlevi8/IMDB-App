import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/features/search/data/model/country_list_model.dart';

abstract class CountryMovieRemoteDatasource {
  Future<CountryListModel> getAllCountry(
      {required int startPage, required int numPage});
}

class CountryMovieRemoteDatasourceImpl implements CountryMovieRemoteDatasource {
  // create dio instance
  final Dio dio;

  const CountryMovieRemoteDatasourceImpl({required this.dio});

  @override
  Future<CountryListModel> getAllCountry(
      {required int startPage, required int numPage}) async {
    // do dio request
    final response = await dio.get(
      "https://public.opendatasoft.com/api/explore/v2.1/catalog/datasets/countries-codes/records?order_by=iso2_code&offset=$startPage&limit=$numPage",
    );

    if (response.statusCode == 200) {
      return CountryListModel.fromJson(response.data['results']);
    } else {
      throw ServerException();
    }
  }
}
