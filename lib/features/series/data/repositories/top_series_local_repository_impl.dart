import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_image_datasource.dart';
import 'package:imdb_apps/features/series/data/datasource/top_series_local_datasource.dart';
import 'package:imdb_apps/features/series/data/models/serie_model.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_entities.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_list_entities.dart';
import 'package:imdb_apps/features/series/domain/repositories/top_series_local_repository.dart';

class TopSeriesLocalRepositoryImpl implements TopSeriesLocalRepository {
  // create instance of top series local datasource
  final TopSeriesLocalDatasourceImpl topSeriesLocalDatasourceImpl;

  // create instance of top movies/series local datasource
  final TopMoviesImageDatasourceImpl topMoviesImageDatasourceImpl;

  const TopSeriesLocalRepositoryImpl({
    required this.topSeriesLocalDatasourceImpl,
    required this.topMoviesImageDatasourceImpl,
  });

  @override
  Future<Either<Failure, String>> addTopSerieLocal(
      {required SerieEntities serieEntities}) async {
    try {
      // download iamge first
      String newImagePath = await topMoviesImageDatasourceImpl.downloadImages(
          imageUrl: serieEntities.primaryImage,
          imageName: serieEntities.movieId);

      // create new serie model object
      SerieModel serieModel = SerieModel(
        movieId: serieEntities.movieId,
        imdbUrl: serieEntities.imdbUrl,
        primaryTitle: serieEntities.primaryTitle,
        originalTitle: serieEntities.originalTitle,
        type: serieEntities.type,
        description: serieEntities.description,
        primaryImage: newImagePath,
        contentRating: serieEntities.contentRating,
        startYear: serieEntities.startYear,
        endYear: serieEntities.endYear,
        releaseDate: serieEntities.releaseDate,
        interests: serieEntities.interests,
        countriesOfOrigins: serieEntities.countriesOfOrigins,
        spokenLanguages: serieEntities.spokenLanguages,
        filmingLocations: serieEntities.filmingLocations,
        productionCompanies: serieEntities.productionCompanies,
        budget: serieEntities.budget,
        grossWorldWide: serieEntities.grossWorldWide,
        genres: serieEntities.genres,
        isAdult: serieEntities.isAdult,
        runTimeMinute: serieEntities.runTimeMinute,
        averageRating: serieEntities.averageRating,
        numVote: serieEntities.numVote,
        extenalLinks: serieEntities.extenalLinks,
      );

      // add model to db
      String response =
          await topSeriesLocalDatasourceImpl.saveTopSerie(serieModel);

      // return response
      return Right(response);
    } on ServerException {
      return Left(ServerFailure(
          errorMessage: "Error when downloading top series to local"));
    }
  }

  @override
  Future<Either<Failure, SerieListEntities>> getAllTopSerieLocal() async {
    try {
      // get data
      SerieListEntities data =
          await topSeriesLocalDatasourceImpl.getAllLocalTopSerie();

      return Right(data);
    } on ServerException {
      return Left(ServerFailure(
          errorMessage: "Error when getting all local top serie"));
    }
  }

  @override
  Future<Either<Failure, String>> deleteTopSerieLocal(
      {required String serieId, required String serieImagePath}) async {
    try {
      // delete data
      String response = await topSeriesLocalDatasourceImpl.deleteLocalTopSerie(
          serieId, serieImagePath);

      return Right(response);
    } on ServerException {
      return Left(
          ServerFailure(errorMessage: "Error when deleting local serie..."));
    }
  }
}
