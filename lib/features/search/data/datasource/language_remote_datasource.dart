import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/features/search/data/model/language_list_model.dart';

abstract class LanguageRemoteDatasource {
  Future<LanguageListModel> getLanguages();
}

class LanguageRemoteDatasourceImpl implements LanguageRemoteDatasource {
  // create instance of dio
  final Dio dio;

  const LanguageRemoteDatasourceImpl({required this.dio});

  @override
  Future<LanguageListModel> getLanguages() async {
    int startPage = 1;
    int numPage = 100;

    // create array to hold data
    List<dynamic> dataResult = [];

    for (int i = 0; i < 3; i++) {
      // create request
      final response = await dio.get(
          "https://public.opendatasoft.com/api/explore/v2.1/catalog/datasets/iso-language-codes-639-1-and-639-2/records?offset=$startPage&limit=$numPage");

      // check for response
      if (response.statusCode == 200) {
        dataResult.addAll(response.data['results']);

        startPage += numPage;
      } else {
        throw ServerException();
      }
    }

    return LanguageListModel.fromJson(dataResult);
  }
}
