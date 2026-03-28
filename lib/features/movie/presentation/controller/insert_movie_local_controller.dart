import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/core/services/service_locator.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_image_datasource.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_local_datasource.dart';
import 'package:imdb_apps/features/movie/data/repositories/top_movie_local_repository_impl.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_entities.dart';
import 'package:imdb_apps/features/movie/domain/usecase/top_movie_local_usecase.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'insert_movie_local_controller.g.dart';

@riverpod
class InsertMovieLocal extends _$InsertMovieLocal {
  @override
  Future<String?> build() async {
    return null;
  }

  Future<String> addMovie(MovieEntities movieItem) async {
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

    Either<Failure, String> data =
        await topMovieLocalUsecase.insertMovie(movie: movieItem);

    return data.fold((error) {
      return 'Error when inserting new movie record to local';
    }, (data) {
      return data;
    });
  }

  Future<void> addMovieRecord(MovieEntities movieItem) async {
    //print("📢 addMovieRecord() called!"); // Debug log
    state = const AsyncValue.loading();

    await Future.delayed(Duration(milliseconds: 500));

    state = await AsyncValue.guard(() async {
      //print("🔄 Inserting data...");
      final result = await addMovie(movieItem);
      //print("✅ Data inserted successfully");
      return result;
    });

    //print("✅ State updated with result: $state");
  }
}
