import 'dart:io';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:path_provider/path_provider.dart';

abstract class TopMoviesImageDatasource {
  Future<String> downloadImages(
      {required String imageUrl, required String imageName});
}

class TopMoviesImageDatasourceImpl implements TopMoviesImageDatasource {
  // create dio instance
  final Dio dio;

  const TopMoviesImageDatasourceImpl({required this.dio});

  @override
  Future<String> downloadImages(
      {required String imageUrl, required String imageName}) async {
    Directory imageDirectory = await getApplicationDocumentsDirectory();

    // path file to directory
    final String pathFile = "${imageDirectory.path}/$imageName.jpg";

    final response = await dio.download(
      imageUrl,
      pathFile,
    );

    // check for response
    if (response.statusCode == 200) {
      return pathFile;
    } else {
      throw ServerException();
    }
  }
}
