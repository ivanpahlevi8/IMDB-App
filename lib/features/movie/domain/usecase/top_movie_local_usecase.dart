import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/movie/data/repositories/top_movie_local_repository_impl.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_entities.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_list_entities.dart';

class TopMovieLocalUsecase {
  // create instance of local repository
  final TopMovieLocalRepositoryImpl topMovieLocalRepositoryImpl;

  const TopMovieLocalUsecase({required this.topMovieLocalRepositoryImpl});

  Future<Either<Failure, MovieListEntities>> getLocalMovies() async {
    return await topMovieLocalRepositoryImpl.getAllMovies();
  }

  Future<Either<Failure, String>> insertMovie(
      {required MovieEntities movie}) async {
    return await topMovieLocalRepositoryImpl.insertMovie(movie);
  }

  Future<Either<Failure, String>> deleteLocalMovie(
      {required String movieId, required String imagePath}) async {
    return await topMovieLocalRepositoryImpl.deleteLocalMovie(
        movieId: movieId, imagePath: imagePath);
  }
}
