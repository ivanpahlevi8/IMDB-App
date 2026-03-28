import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_list_entities.dart';

abstract class TopMovieRepositorie {
  Future<Either<Failure, MovieListEntities>> getTopMovies();
  Future<Either<Failure, MovieListEntities>> getTopBoxMovies();
  Future<Either<Failure, MovieListEntities>> getPopularMovies();
}
