import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_datasource.dart';
import 'package:imdb_apps/features/movie/data/repositories/top_movie_repositorie_impl.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_list_entities.dart';
import 'package:imdb_apps/features/movie/domain/usecase/top_movie_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'popular_movie_controller.g.dart';

@riverpod
class PopularMovie extends _$PopularMovie {
  @override
  Future<MovieListEntities> build() async {
    return search();
  }

  Future<MovieListEntities> search() async {
    // create instance of datasource
    TopMoviesDatasourceImpl topMoviesDatasourceImpl =
        TopMoviesDatasourceImpl(dio: Dio());

    // create instance of repositories
    TopMovieRepositorieImpl topMovieRepositorieImpl = TopMovieRepositorieImpl(
        topMoviesDatasourceImpl: topMoviesDatasourceImpl);

    // create instance of use case
    TopMovieUsecase topMovieUsecase =
        TopMovieUsecase(topMovieRepositorie: topMovieRepositorieImpl);

    Either<Failure, MovieListEntities> data =
        await topMovieUsecase.getAllPopularMovies();

    return data.fold((err) {
      return MovieListEntities(allMovies: []);
    }, (data) {
      return data;
    });
  }
}
