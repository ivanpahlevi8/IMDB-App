import 'package:imdb_apps/features/upcoming_movie_country/data/model/production_item_model.dart';
import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/item_movie_entitiy.dart';

class ItemMovieModel extends ItemMovieEntitiy {
  ItemMovieModel({
    required super.id,
    required super.url,
    required super.originalTitle,
    required super.primaryTitle,
    required super.description,
    required super.contentRating,
    required super.releaseDate,
    required super.startYear,
    required super.endYear,
    required super.genre,
    required super.primaryImage,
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

  factory ItemMovieModel.fromJson(Map<String, dynamic> json) {
    // create production company list
    List<ProductionItemModel> productionCompany =
        ((json['productionCompanies'] ?? []) as List<dynamic>).map((item) {
      return ProductionItemModel.fromJson(item);
    }).toList();

    return ItemMovieModel(
      id: json['id'] ?? '',
      url: json['url'] ?? '',
      originalTitle: json['originalTitle'] ?? '',
      primaryTitle: json['primaryTitle'] ?? '',
      description: json['description'] ?? "",
      contentRating: json['contentRating'] ?? "",
      releaseDate: json['releaseDate'] ?? "",
      startYear: json['startYear'] ?? 0,
      endYear: json['endYear'] ?? 0,
      genre: List<String>.from((json['genres'] ?? []) as List<dynamic>),
      primaryImage: json['primaryImage'] ?? '',
      interests: List<String>.from((json['interests'] ?? []) as List<dynamic>),
      countriesOrigin:
          List<String>.from((json['countriesOfOrigin'] ?? []) as List<dynamic>),
      externalLinks: [],
      spokenLanguages:
          List<String>.from((json['spokenLanguages'] ?? []) as List<dynamic>),
      filmingLocation:
          List<String>.from((json['filmingLocations'] ?? []) as List<dynamic>),
      productionCompanies: productionCompany,
      budget: json['budget'] ?? 0,
      grossWorldWide: json['grossWorldwide'] ?? 0,
      isAdult: json['isAdult'] ?? false,
      runtimeMinute: json['runtimeMinutes'] ?? 0,
      averageRating: (json['averageRating'] == null)
          ? 0.0 // Default value when null
          : (json['averageRating'] is String)
              ? double.tryParse(json['averageRating'] as String) ?? 0.0
              : (json['averageRating'] is int)
                  ? (json['averageRating'] as int).toDouble()
                  : json['averageRating'] as double,
      numVotes: json['numVotes'] ?? 0,
    );
  }
}
