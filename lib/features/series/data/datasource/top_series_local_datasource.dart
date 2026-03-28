import 'dart:io';

import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/features/movie/data/collections/production_company_collection.dart';
import 'package:imdb_apps/features/movie/data/model/production_company_model.dart';
import 'package:imdb_apps/features/movie/domain/entities/production_company_entitity.dart';
import 'package:imdb_apps/features/series/data/collection/serie_collection.dart';
import 'package:imdb_apps/features/series/data/models/serie_list_model.dart';
import 'package:imdb_apps/features/series/data/models/serie_model.dart';
import 'package:isar/isar.dart';

abstract class TopSeriesLocalDatasource {
  Future<String> saveTopSerie(SerieModel serieModel);
  Future<SerieListModel> getAllLocalTopSerie();
  Future<String> deleteLocalTopSerie(String serieId, String imagePath);
}

class TopSeriesLocalDatasourceImpl implements TopSeriesLocalDatasource {
  // create instance of isar
  final Isar isar;

  const TopSeriesLocalDatasourceImpl({required this.isar});

  @override
  Future<SerieListModel> getAllLocalTopSerie() async {
    try {
      // get all serie collection from local
      List<SerieCollection> allSerieCollection =
          await isar.serieCollections.where().findAll();

      // create list of serie local model
      List<SerieModel> allSerieModel = allSerieCollection.map((item) {
        // get list of production companies
        List<ProductionCompanyModel> allProductionCompany =
            item.productionCompanies.filter().findAllSync().map((itemCompany) {
          return ProductionCompanyModel(
            companyId: itemCompany.companyInputId,
            companyName: itemCompany.companyName,
          );
        }).toList();

        return SerieModel(
          movieId: item.serieId,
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
          productionCompanies: allProductionCompany,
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

      return SerieListModel(allSeries: allSerieModel);
    } on Exception {
      throw ServerException();
    }
  }

  @override
  Future<String> saveTopSerie(SerieModel serieModel) async {
    // create serie collection
    SerieCollection serieCollection = SerieCollection();

    // assign value to serie collection
    serieCollection.serieId = serieModel.movieId;
    serieCollection.url = serieModel.imdbUrl;
    serieCollection.primaryTitle = serieModel.primaryTitle;
    serieCollection.originalTitle = serieModel.originalTitle;
    serieCollection.type = serieModel.type;
    serieCollection.description = serieModel.description;
    serieCollection.primaryImage = serieModel.primaryImage;
    serieCollection.contentRating = serieModel.contentRating;
    serieCollection.startYear = serieModel.startYear;
    serieCollection.endYear = serieModel.endYear;
    serieCollection.releaseDate = serieModel.releaseDate;
    serieCollection.interests = serieModel.interests;
    serieCollection.countriesOfOrigin = serieModel.countriesOfOrigins;
    serieCollection.externalLinks = serieModel.extenalLinks;
    serieCollection.spokenLanguages = serieModel.spokenLanguages;
    serieCollection.filmingLocations = serieModel.filmingLocations;
    serieCollection.budget = serieModel.budget;
    serieCollection.grossWorldWide = serieModel.grossWorldWide;
    serieCollection.genres = serieModel.genres;
    serieCollection.isAdult = serieModel.isAdult;
    serieCollection.runtimeMinutes = serieModel.runTimeMinute;
    serieCollection.averageRating = serieModel.averageRating;
    serieCollection.numVotes = serieModel.numVote;

    // assign value for production company
    for (int i = 0; i < serieModel.productionCompanies.length; i++) {
      // get production model from data
      ProductionCompanyEntitity productionCompanyModel =
          serieModel.productionCompanies[i];

      // create production collection
      ProductionCompanyCollection productionCompanyCollection =
          ProductionCompanyCollection();

      // assign value to production company collection
      productionCompanyCollection.companyInputId =
          productionCompanyModel.companyId;
      productionCompanyCollection.companyName =
          productionCompanyModel.companyName;

      // add to serie collection
      serieCollection.productionCompanies.add(productionCompanyCollection);

      try {
        await isar.writeTxn(() async {
          await isar.serieCollections.put(serieCollection);
          await isar.productionCompanyCollections
              .put(productionCompanyCollection);
          await serieCollection.productionCompanies.save();
        });
      } on ServerException {
        throw Exception();
      }
    }

    return "Success save top serie on local";
  }

  @override
  Future<String> deleteLocalTopSerie(String serieId, String imagePath) async {
    try {
      isar.writeTxn(() async {
        await isar.serieCollections
            .filter()
            .serieIdEqualTo(serieId)
            .deleteAll();
      });

      // get file path
      final File file = File(imagePath);

      // delete data
      if (await file.exists()) {
        await file.delete();
      }

      return "Success deleting serie local file...";
    } on ServerException {
      throw Exception();
    }
  }
}
