import 'package:imdb_apps/features/detail/domain/entitiy/person_entitiy.dart';
import 'package:imdb_apps/features/detail/domain/entitiy/release_date_entity.dart';

class DetailEntitiy {
  final String id;
  final String url;
  final String primaryTitle;
  final String originalTitle;
  final String type;
  final List<String> genres;
  final bool isAdult;
  final int startYear;
  final int endYear;
  final int runtimeMinute;
  final double averageRating;
  final int numVotes;
  final String description;
  final String primaryImage;
  final String contentRating;
  final ReleaseDateEntity releaseDate;
  final List<String> interests;
  final List<String> countriesOfOrigin;
  final List<String> externalLink;
  final List<String> spokenLanguages;
  final List<String> filmingLocations;
  final int budget;
  final int grossWorldWide;
  final List<PersonEntitiy> directors;
  final List<PersonEntitiy> writers;
  final List<PersonEntitiy> cast;

  const DetailEntitiy(
      {required this.id,
      required this.url,
      required this.primaryTitle,
      required this.originalTitle,
      required this.type,
      required this.genres,
      required this.isAdult,
      required this.startYear,
      required this.endYear,
      required this.runtimeMinute,
      required this.averageRating,
      required this.numVotes,
      required this.description,
      required this.primaryImage,
      required this.contentRating,
      required this.releaseDate,
      required this.interests,
      required this.countriesOfOrigin,
      required this.externalLink,
      required this.spokenLanguages,
      required this.filmingLocations,
      required this.budget,
      required this.grossWorldWide,
      required this.directors,
      required this.writers,
      required this.cast});
}
