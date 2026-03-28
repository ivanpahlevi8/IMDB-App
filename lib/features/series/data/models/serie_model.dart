import 'package:imdb_apps/features/movie/data/model/production_company_model.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_entities.dart';

class SerieModel extends SerieEntities {
  SerieModel({
    required super.movieId,
    required super.imdbUrl,
    required super.primaryTitle,
    required super.originalTitle,
    required super.type,
    required super.description,
    required super.primaryImage,
    required super.contentRating,
    required super.startYear,
    required super.endYear,
    required super.releaseDate,
    required super.interests,
    required super.countriesOfOrigins,
    required super.spokenLanguages,
    required super.filmingLocations,
    required super.productionCompanies,
    required super.budget,
    required super.grossWorldWide,
    required super.genres,
    required super.isAdult,
    required super.runTimeMinute,
    required super.averageRating,
    required super.numVote,
    required super.extenalLinks,
  });

  factory SerieModel.fromJson(Map<String, dynamic> json) {
    return SerieModel(
      movieId: json['id'] ?? "",
      imdbUrl: json['url'] ?? "",
      primaryTitle: json['primaryTitle'] ?? "",
      originalTitle: json['originalTitle'] ?? "",
      type: json['type'] ?? "",
      description: json['description'] ?? "",
      primaryImage: json['primaryImage'] ?? "",
      contentRating: json['contentRating'] ?? "",
      startYear: json['startYear'] ?? 2000,
      endYear: json['endYear'] ?? 0,
      releaseDate: json['releaseDate'] ?? "",
      interests: List<String>.from((json['interests'] ?? []) as List<dynamic>),
      countriesOfOrigins:
          List<String>.from((json['countriesOfOrigin'] ?? []) as List<dynamic>),
      extenalLinks:
          List<String>.from((json['externalLinks'] ?? []) as List<dynamic>),
      spokenLanguages:
          List<String>.from((json['spokenLanguages'] ?? []) as List<dynamic>),
      filmingLocations:
          List<String>.from((json['filmingLocations'] ?? []) as List<dynamic>),
      productionCompanies:
          ((json['productionCompanies'] ?? []) as List<dynamic>).map((item) {
        return ProductionCompanyModel.fromJson(item);
      }).toList(),
      budget: json['budget'] ?? 0,
      grossWorldWide: json['grossWorldWide'] ?? 0,
      genres: List<String>.from((json['genres'] ?? []) as List<dynamic>),
      isAdult: json['isAdult'] ?? false,
      runTimeMinute: json['runtimeminutes'] ?? 0,
      averageRating: (json['averageRating'] as num?)?.toDouble() ?? 0.0,
      numVote: json['numVotes'] ?? 0,
    );
  }
}
