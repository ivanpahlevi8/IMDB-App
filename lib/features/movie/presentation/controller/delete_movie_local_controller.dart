import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/core/services/service_locator.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_image_datasource.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_local_datasource.dart';
import 'package:imdb_apps/features/movie/data/repositories/top_movie_local_repository_impl.dart';
import 'package:imdb_apps/features/movie/domain/usecase/top_movie_local_usecase.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'delete_movie_local_controller.g.dart';

@riverpod
class DeleteMovieLocal extends _$DeleteMovieLocal {
  @override
  Future<String?> build() async {
    return null;
  }

  Future<void> deleteDataMovie(
      {required String movieId, required String imagePath}) async {
    print("📢 deleteDataMovie() called!"); // Debug log
    state = const AsyncValue.loading();

    await Future.delayed(Duration(milliseconds: 500));

    state = await AsyncValue.guard(() async {
      print("🔄 Deleting data...");
      final result = await deleteData(movieId: movieId, imagePath: imagePath);
      print("✅ Data deleted successfully");
      return result.isNotEmpty ? result : "Movie deleted successfully!";
    });

    print("✅ State updated with result: $state");
  }

  Future<String> deleteData(
      {required String movieId, required String imagePath}) async {
    // create instance of isar
    final isar = sl<Isar>();

    // create instance of local datasource
    TopMoviesLocalDataSourceImpl topMoviesLocalDataSourceImpl =
        TopMoviesLocalDataSourceImpl(isar: isar);

    // instance for download image
    TopMoviesImageDatasourceImpl topMoviesImageDatasource =
        TopMoviesImageDatasourceImpl(dio: Dio());

    // create instance of local movies repository
    TopMovieLocalRepositoryImpl topMovieLocalRepositoryImpl =
        TopMovieLocalRepositoryImpl(
      topMoviesLocalDataSourceImpl: topMoviesLocalDataSourceImpl,
      topMoviesImageDatasource: topMoviesImageDatasource,
    );

    // create instance of loca movies usecase
    TopMovieLocalUsecase topMovieLocalUsecase = TopMovieLocalUsecase(
        topMovieLocalRepositoryImpl: topMovieLocalRepositoryImpl);

    // delete data
    Either<Failure, String> response = await topMovieLocalUsecase
        .deleteLocalMovie(movieId: movieId, imagePath: imagePath);

    return response.fold((error) {
      return "Error when deleting image with id : $id";
    }, (data) {
      return data;
    });
  }
}
