import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_datasource.dart';
import 'package:imdb_apps/features/movie/data/model/movie_list_model.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_list_entities.dart';
import 'package:imdb_apps/features/movie/domain/repositories/top_movie_repositorie.dart';

class TopMovieRepositorieImpl implements TopMovieRepositorie {
  // create instance of datasource
  final TopMoviesDatasourceImpl topMoviesDatasourceImpl;

  const TopMovieRepositorieImpl({required this.topMoviesDatasourceImpl});

  @override
  Future<Either<Failure, MovieListEntities>> getTopMovies() async {
    try {
      // get movies from data source
      MovieListModel allMovies = await topMoviesDatasourceImpl.getTopMovies();

      return Right(allMovies);
    } on ServerException {
      return Left(
          ServerFailure(errorMessage: "Error when getting all top movies"));
    }
  }

  @override
  Future<Either<Failure, MovieListEntities>> getPopularMovies() async {
    try {
      // get movies from data source
      MovieListModel allMovies =
          await topMoviesDatasourceImpl.getPopularMovies();

      return Right(allMovies);
    } on ServerException {
      return Left(
          ServerFailure(errorMessage: "Error when getting all top movies"));
    }
  }

  @override
  Future<Either<Failure, MovieListEntities>> getTopBoxMovies() async {
    try {
      // get movies from data source
      MovieListModel allMovies = await topMoviesDatasourceImpl.getUsBoxMovies();

      return Right(allMovies);
    } on ServerException {
      return Left(
          ServerFailure(errorMessage: "Error when getting all top movies"));
    }
  }
}
