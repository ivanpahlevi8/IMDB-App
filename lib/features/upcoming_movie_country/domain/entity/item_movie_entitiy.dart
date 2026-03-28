import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/production_item_entity.dart';

class ItemMovieEntitiy {
  final String id;
  final String url;
  final String originalTitle;
  final String primaryTitle;
  final String description;
  final String contentRating;
  final String releaseDate;
  final int startYear;
  final int endYear;
  final List<String> genre;
  final String primaryImage;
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

  const ItemMovieEntitiy({
    required this.id,
    required this.url,
    required this.originalTitle,
    required this.primaryTitle,
    required this.description,
    required this.contentRating,
    required this.releaseDate,
    required this.startYear,
    required this.endYear,
    required this.genre,
    required this.primaryImage,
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
