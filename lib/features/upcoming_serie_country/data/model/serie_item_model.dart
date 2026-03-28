import 'package:imdb_apps/features/upcoming_movie_country/data/model/production_item_model.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/entity/serie_item_entity.dart';

class SerieItemModel extends SerieItemEntity {
  SerieItemModel({
    required super.id,
    required super.url,
    required super.primaryTitle,
    required super.originalTitle,
    required super.description,
    required super.primaryImage,
    required super.contentRating,
    required super.startYear,
    required super.endYear,
    required super.releaseDate,
    required super.interests,
    required super.countriesOrigin,
    required super.externalLinks,
    required super.spokenLanguages,
    required super.filmingLocation,
    required super.productionCompanies,
    required super.budget,
    required super.grossWorldWide,
    required super.isAdult,
    required super.runtimeMinute,
    required super.averageRating,
    required super.numVotes,
  });

  factory SerieItemModel.fromJson(Map<String, dynamic> json) {
    // create production companies list
    List<ProductionItemModel> allProduction =
        ((json['productionCompanies'] ?? []) as List<dynamic>).map((item) {
      return ProductionItemModel.fromJson(item);
    }).toList();

    return SerieItemModel(
      id: json['id'] ?? "",
      url: json['url'] ?? "",
      primaryTitle: json['primaryTitle'] ?? "No Primary Title",
      originalTitle: json['originalTitle'] ?? "No Original Title",
      description: json['description'] ?? "No Description",
      primaryImage: json['primaryImage'] ?? "",
      contentRating: json['contentRating'] ?? "",
      startYear: json['startYear'] ?? 0,
      endYear: json['endYear'] ?? 0,
      releaseDate: json['releaseDate'] ?? "",
      interests: List<String>.from((json['interests'] ?? []) as List<dynamic>),
      countriesOrigin:
          List<String>.from((json['countriesOfOrigin'] ?? []) as List<dynamic>),
      externalLinks:
          List<String>.from((json['externalLinks'] ?? []) as List<dynamic>),
      spokenLanguages:
          List<String>.from((json['spokenLanguages'] ?? []) as List<dynamic>),
      filmingLocation:
          List<String>.from((json['filmingLocations'] ?? []) as List<dynamic>),
      productionCompanies: allProduction,
      budget: json['budget'] ?? 0,
      grossWorldWide: json['grossWorldwide'] ?? 0,
      isAdult: json['isAdult'] ?? false,
      runtimeMinute: json['runtimeMinutes'] ?? 0,
      averageRating: (json['averageRating'] is String)
          ? double.tryParse(json['averageRating']) ?? 0.0
          : (json['averageRating'] is double
              ? json['averageRating']
              : (json['averageRating'] is int)
                  ? (json['averageRating'] as int).toDouble()
                  : 0.0),
      numVotes: json['numVotes'] ?? 0,
    );
  }
}
