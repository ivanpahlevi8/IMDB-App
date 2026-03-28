import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/core/services/service_locator.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_image_datasource.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_local_datasource.dart';
import 'package:imdb_apps/features/movie/data/repositories/top_movie_local_repository_impl.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_list_entities.dart';
import 'package:imdb_apps/features/movie/domain/usecase/top_movie_local_usecase.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'top_movie_local_controller.g.dart';

@riverpod
class TopMovieLocal extends _$TopMovieLocal {
  @override
  Future<MovieListEntities> build() {
    return search();
  }

  Future<MovieListEntities> search() async {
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

    Either<Failure, MovieListEntities> data =
        await topMovieLocalUsecase.getLocalMovies();

    return data.fold((error) {
      return MovieListEntities(allMovies: []);
    }, (data) {
      return data;
    });
  }
}
