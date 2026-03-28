import 'package:imdb_apps/features/search-series/domain/entity/search_serie_item_entity.dart';

class SearchSerieItemModel extends SearchSerieItemEntity {
  SearchSerieItemModel({
    required super.id,
    required super.primaryTitle,
    required super.originalTitle,
    required super.type,
    required super.description,
    required super.primaryImage,
    required super.contentRating,
    required super.isAdult,
    required super.releaseDate,
    required super.startYear,
    required super.endYear,
    required super.runTimeMinutes,
    required super.genres,
    required super.interests,
    required super.countriesOfOrigin,
    required super.externalLinks,
    required super.spokenLanguages,
    required super.filmingLocation,
    required super.originalLanguage,
    required super.budget,
    required super.grossWorldWide,
    required super.averageRating,
    required super.numVotes,
  });

  factory SearchSerieItemModel.fromJson(Map<String, dynamic> json) {
    return SearchSerieItemModel(
      id: json['id'] ?? "",
      primaryTitle: json['primaryTitle'] ?? "",
      originalTitle: json['originalTitle'] ?? "",
      type: json['type'] ?? "",
      description: json['description'] ?? "",
      primaryImage: json['primaryImage'] ?? "",
      contentRating: json['contentRating'] ?? "",
      isAdult: (json['isAdult'] ?? false) as bool,
      releaseDate: json['releaseDate'] ?? "",
      startYear: json['startYear'] ?? 0,
      endYear: json['endYear'] ?? 0,
      runTimeMinutes: json['runtimeMinutes'] ?? 0,
      genres: (json['genres'] is List)
          ? List<String>.from((json['genres'] ?? []) as List<dynamic>)
          : [],
      interests: (json['interests'] is List)
          ? List<String>.from((json['interests'] ?? []) as List<dynamic>)
          : [],
      countriesOfOrigin: (json['countriesOfOrigin'] is List)
          ? List<String>.from(
              (json['countriesOfOrigin'] ?? []) as List<dynamic>)
          : [],
      externalLinks: (json['externalLinks'] is List)
          ? List<String>.from((json['externalLinks'] ?? []) as List<dynamic>)
          : [],
      spokenLanguages: (json['spokenLanguages'] is List)
          ? List<String>.from((json['spokenLanguages'] ?? []) as List<dynamic>)
          : [],
      filmingLocation: (json['filmingLocations'] is List)
          ? List<String>.from((json['filmingLocations'] ?? []) as List<dynamic>)
          : [],
      originalLanguage: (json['originalLanguages'] is List)
          ? List<String>.from(
              (json['originalLanguages'] ?? []) as List<dynamic>)
          : [],
      budget: json['budget'] ?? 0,
      grossWorldWide: json['grossWorldwide'] ?? 0,
      averageRating: (json['averageRating'] is String)
          ? double.tryParse(json['averageRating']) ?? 0.0
          : (json['averageRating'] is int)
              ? ((json['averageRating'] ?? 0) as int).toDouble()
              : ((json['averageRating'] ?? 0.0) as double),
      numVotes: json['numVotes'] ?? 0,
    );
  }
}
