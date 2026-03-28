import 'package:imdb_apps/features/movie/domain/entities/production_company_entitity.dart';

class SerieEntities {
  final String movieId;
  final String imdbUrl;
  final String primaryTitle;
  final String originalTitle;
  final String type;
  final String description;
  final String primaryImage;
  final String contentRating;
  final int startYear;
  final int endYear;
  final String releaseDate;
  final List<String> interests;
  final List<String> countriesOfOrigins;
  final List<String> extenalLinks;
  final List<String> spokenLanguages;
  final List<String> filmingLocations;
  final List<ProductionCompanyEntitity> productionCompanies;
  final int budget;
  final int grossWorldWide;
  final List<String> genres;
  final bool isAdult;
  final int runTimeMinute;
  final double averageRating;
  final int numVote;

  const SerieEntities({
    required this.movieId,
    required this.imdbUrl,
    required this.primaryTitle,
    required this.originalTitle,
    required this.type,
    required this.description,
    required this.primaryImage,
    required this.contentRating,
    required this.startYear,
    required this.endYear,
    required this.releaseDate,
    required this.interests,
    required this.countriesOfOrigins,
    required this.extenalLinks,
    required this.spokenLanguages,
    required this.filmingLocations,
    required this.productionCompanies,
    required this.budget,
    required this.grossWorldWide,
    required this.genres,
    required this.isAdult,
    required this.runTimeMinute,
    required this.averageRating,
    required this.numVote,
  });
}
