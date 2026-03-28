import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_list_entities.dart';
import 'package:imdb_apps/features/movie/domain/repositories/top_movie_repositorie.dart';

class TopMovieUsecase {
  // create instance of repositories
  final TopMovieRepositorie topMovieRepositorie;

  const TopMovieUsecase({required this.topMovieRepositorie});

  Future<Either<Failure, MovieListEntities>> getAllTopMovies() async {
    return await topMovieRepositorie.getTopMovies();
  }

  Future<Either<Failure, MovieListEntities>> getAllPopularMovies() async {
    return await topMovieRepositorie.getPopularMovies();
  }

  Future<Either<Failure, MovieListEntities>> getAllBoxMovies() async {
    return await topMovieRepositorie.getTopBoxMovies();
  }
}
