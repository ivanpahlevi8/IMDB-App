import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_image_datasource.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_local_datasource.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_entities.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_list_entities.dart';
import 'package:imdb_apps/features/movie/domain/repositories/top_movie_local_repository.dart';

class TopMovieLocalRepositoryImpl implements TopMovieLocalRepository {
  // create instance of top movie local datasource
  final TopMoviesLocalDataSourceImpl topMoviesLocalDataSourceImpl;

  // create instance of top movie image download
  final TopMoviesImageDatasource topMoviesImageDatasource;

  const TopMovieLocalRepositoryImpl({
    required this.topMoviesLocalDataSourceImpl,
    required this.topMoviesImageDatasource,
  });

  @override
  Future<Either<Failure, MovieListEntities>> getAllMovies() async {
    try {
      // get data
      MovieListEntities data =
          await topMoviesLocalDataSourceImpl.getAllLocalTopMovie();

      // return data
      return Right(data);
    } on Exception {
      return Left(
          LocalFaulure(errorMessage: "Error when getting all local movies"));
    }
  }

  @override
  Future<Either<Failure, String>> insertMovie(MovieEntities movieEntity) async {
    try {
      // download image
      String pathFile = await topMoviesImageDatasource.downloadImages(
          imageUrl: movieEntity.primaryImage, imageName: movieEntity.movieId);

      // create new movie entity object
      MovieEntities newMovieObj = MovieEntities(
        movieId: movieEntity.movieId,
        imdbUrl: movieEntity.imdbUrl,
        primaryTitle: movieEntity.primaryTitle,
        originalTitle: movieEntity.originalTitle,
        type: movieEntity.type,
        description: movieEntity.description,
        primaryImage: pathFile,
        contentRating: movieEntity.contentRating,
        startYear: movieEntity.startYear,
        endYear: movieEntity.endYear,
        releaseDate: movieEntity.releaseDate,
        interests: movieEntity.interests,
        countriesOfOrigins: movieEntity.countriesOfOrigins,
        extenalLinks: movieEntity.extenalLinks,
        spokenLanguages: movieEntity.spokenLanguages,
        filmingLocations: movieEntity.filmingLocations,
        productionCompanies: movieEntity.productionCompanies,
        budget: movieEntity.budget,
        grossWorldWide: movieEntity.grossWorldWide,
        genres: movieEntity.genres,
        isAdult: movieEntity.isAdult,
        runTimeMinute: movieEntity.runTimeMinute,
        averageRating: movieEntity.averageRating,
        numVote: movieEntity.numVote,
      );

      String response = await topMoviesLocalDataSourceImpl.insertLocalTopMovie(
          movieModel: newMovieObj);

      return Right(response);
    } on Exception {
      return Left(
          LocalFaulure(errorMessage: "Error when inserting movies record"));
    }
  }

  @override
  Future<Either<Failure, String>> deleteLocalMovie(
      {required String movieId, required String imagePath}) async {
    try {
      String response = await topMoviesLocalDataSourceImpl.deleteLocalTopMovie(
          movieId: movieId, imagePath: imagePath);

      return Right(response);
    } on Exception {
      return Left(
          ServerFailure(errorMessage: "Error when deleting local movie..."));
    }
  }
}
