import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/features/detail/data/datasource/image_imdb_remote_datasource.dart';
import 'package:imdb_apps/features/detail/data/model/detail_model.dart';

abstract class DetailRemoteDatasource {
  Future<DetailModel> getDetail(String id);
}

class DetailRemoteDatasourceImpl implements DetailRemoteDatasource {
  // create dio instance
  final Dio dio;
  final ImageImdbRemoteDatasourceImpl imageImdbRemoteDatasourceImpl;

  const DetailRemoteDatasourceImpl({
    required this.dio,
    required this.imageImdbRemoteDatasourceImpl,
  });

  @override
  Future<DetailModel> getDetail(String id) async {
    // do request
    final response =
        await dio.get("https://imdb236.p.rapidapi.com/api/imdb/$id",
            options: Options(headers: {
              "X-RapidAPI-Host": "imdb236.p.rapidapi.com",
              "x-rapidapi-key":
                  "68498b1b29msh52a91a8d5f81371p16a17djsne3c8c787fd18",
            }));

    if (response.statusCode == 200) {
      // get image
      final dataParsed = DetailModel.fromJson(response.data);

      // // get person object
      // final directorObject = dataParsed.directors.map((data) {
      //   return data.url;
      // }).toList();

      // final wirtersObject = dataParsed.writers.map((data) {
      //   return data.url;
      // }).toList();

      // final castsObject = dataParsed.cast.map((data) {
      //   return data.url;
      // }).toList();

      // final directorImageUrl =
      //     await imageImdbRemoteDatasourceImpl.getImages(directorObject);

      // final writerImageUrl =
      //     await imageImdbRemoteDatasourceImpl.getImages(wirtersObject);

      // final castImageUrl =
      //     await imageImdbRemoteDatasourceImpl.getImages(castsObject);

      // // update image url for each person
      // for (int i = 0; i < directorObject.length; i++) {
      //   dataParsed.directors[i].imageUrl = directorImageUrl[i];
      // }

      // for (int i = 0; i < wirtersObject.length; i++) {
      //   dataParsed.writers[i].imageUrl = writerImageUrl[i];
      // }

      // for (int i = 0; i < castsObject.length; i++) {
      //   dataParsed.cast[i].imageUrl = castImageUrl[i];
      // }

      // return value
      return dataParsed;
    } else {
      throw ServerException();
    }
  }
}
