import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_entities.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_list_entities.dart';

abstract class TopMovieLocalRepository {
  Future<Either<Failure, MovieListEntities>> getAllMovies();
  Future<Either<Failure, String>> insertMovie(MovieEntities movieEntity);
  Future<Either<Failure, String>> deleteLocalMovie(
      {required String movieId, required String imagePath});
}
