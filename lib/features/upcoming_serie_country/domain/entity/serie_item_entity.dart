import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/production_item_entity.dart';

class SerieItemEntity {
  final String id;
  final String url;
  final String primaryTitle;
  final String originalTitle;
  final String description;
  final String primaryImage;
  final String contentRating;
  final int startYear;
  final int endYear;
  final String releaseDate;
  final List<String> interests;
  final List<String> countriesOrigin;
  final List<String> externalLinks;
  final List<String> spokenLanguages;
  final List<String> filmingLocation;
  final List<ProductionItemEntity> productionCompanies;
  final int budget;
  final int grossWorldWide;
  final bool isAdult;
  final int runtimeMinute;
  final double averageRating;
  final int numVotes;
  const SerieItemEntity({
    required this.id,
    required this.url,
    required this.primaryTitle,
    required this.originalTitle,
    required this.description,
    required this.primaryImage,
    required this.contentRating,
    required this.startYear,
    required this.endYear,
    required this.releaseDate,
    required this.interests,
    required this.countriesOrigin,
    required this.externalLinks,
    required this.spokenLanguages,
    required this.filmingLocation,
    required this.productionCompanies,
    required this.budget,
    required this.grossWorldWide,
    required this.isAdult,
    required this.runtimeMinute,
    required this.averageRating,
    required this.numVotes,
  });
}
