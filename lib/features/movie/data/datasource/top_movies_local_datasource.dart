import 'dart:io';

import 'package:imdb_apps/features/movie/data/collections/movie_collection.dart';
import 'package:imdb_apps/features/movie/data/collections/production_company_collection.dart';
import 'package:imdb_apps/features/movie/data/model/movie_list_model.dart';
import 'package:imdb_apps/features/movie/data/model/movie_model.dart';
import 'package:imdb_apps/features/movie/data/model/production_company_model.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_entities.dart';
import 'package:isar/isar.dart';

abstract class TopMoviesLocalDatasource {
  Future<MovieListModel> getAllLocalTopMovie();
  Future<String> insertLocalTopMovie({required MovieEntities movieModel});
  Future<String> deleteLocalTopMovie({
    required String movieId,
    required String imagePath,
  });
}

class TopMoviesLocalDataSourceImpl implements TopMoviesLocalDatasource {
  final Isar isar;

  const TopMoviesLocalDataSourceImpl({required this.isar});

  @override
  Future<MovieListModel> getAllLocalTopMovie() async {
    try {
      // get all movie collection from local
      List<MovieCollection> allMovieLocal =
          await isar.movieCollections.where().findAll();

      // create list of movie model
      List<MovieModel> allMovieModel = allMovieLocal.map((item) {
        return MovieModel(
          movieId: item.movieInputId,
          imdbUrl: item.url,
          primaryTitle: item.primaryTitle,
          originalTitle: item.originalTitle,
          type: item.type,
          description: item.description,
          primaryImage: item.primaryImage,
          contentRating: item.contentRating,
          startYear: item.startYear,
          endYear: item.endYear,
          releaseDate: item.releaseDate,
          interests: item.interests,
          countriesOfOrigins: item.countriesOfOrigin,
          spokenLanguages: item.spokenLanguages,
          filmingLocations: item.filmingLocations,
          productionCompanies:
              item.productionCompanyCollection.toList().map((item) {
            return ProductionCompanyModel(
                companyId: item.companyInputId, companyName: item.companyName);
          }).toList(),
          budget: item.budget,
          grossWorldWide: item.grossWorldWide,
          genres: item.genres,
          isAdult: item.isAdult,
          runTimeMinute: item.runtimeMinutes,
          averageRating: item.averageRating,
          numVote: item.numVotes,
          extenalLinks: item.externalLinks,
        );
      }).toList();

      // return data
      return MovieListModel(allMovies: allMovieModel);
    } on Exception {
      throw Exception();
    }
  }

  @override
  Future<String> insertLocalTopMovie(
      {required MovieEntities movieModel}) async {
    // create movie collection
    MovieCollection movieCollection = MovieCollection();

    // assign value to movie collection
    movieCollection.movieInputId = movieModel.movieId;
    movieCollection.url = movieModel.imdbUrl;
    movieCollection.primaryTitle = movieModel.primaryTitle;
    movieCollection.originalTitle = movieModel.originalTitle;
    movieCollection.type = movieModel.type;
    movieCollection.description = movieModel.description;
    movieCollection.primaryImage = movieModel.primaryImage;
    movieCollection.contentRating = movieModel.contentRating;
    movieCollection.startYear = movieModel.startYear;
    movieCollection.endYear = movieModel.endYear;
    movieCollection.releaseDate = movieModel.releaseDate;
    movieCollection.interests = movieModel.interests;
    movieCollection.countriesOfOrigin = movieModel.countriesOfOrigins;
    movieCollection.externalLinks = movieModel.extenalLinks;
    movieCollection.spokenLanguages = movieModel.spokenLanguages;
    movieCollection.filmingLocations = movieModel.filmingLocations;
    movieCollection.productionCompanyCollection
        .addAll(movieModel.productionCompanies.map((item) {
      return ProductionCompanyCollection()
        ..companyInputId = item.companyId
        ..companyName = item.companyName;
    }).toList());
    movieCollection.budget = movieModel.budget;
    movieCollection.grossWorldWide = movieModel.grossWorldWide;
    movieCollection.genres = movieModel.genres;
    movieCollection.isAdult = movieModel.isAdult;
    movieCollection.runtimeMinutes = movieModel.runTimeMinute;
    movieCollection.averageRating = movieModel.averageRating;
    movieCollection.numVotes = movieModel.numVote;

    // add collection to string
    try {
      await isar.writeTxn(() async {
        await isar.movieCollections.put(movieCollection);
      });

      return "Success inserting new record of movie collection";
    } on Exception {
      throw Exception();
    }
  }

  @override
  Future<String> deleteLocalTopMovie({
    required String movieId,
    required String imagePath,
  }) async {
    try {
      // delete movie item in local
      await isar.writeTxn(() async {
        await isar.movieCollections
            .filter()
            .movieInputIdEqualTo(movieId)
            .deleteAll();
      });

      // get file path
      final String pathFile = imagePath;

      // get file
      final File file = File(pathFile);

      // delete data
      if (await file.exists()) {
        await file.delete();
      }

      // return data
      return "Success deleting movie local file...";
    } on Exception {
      throw Exception();
    }
  }
}
