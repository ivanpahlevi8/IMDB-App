import 'package:imdb_apps/features/movie/data/collections/production_company_collection.dart';
import 'package:isar/isar.dart';

part 'movie_collection.g.dart';

@Collection()
class MovieCollection {
  Id? movieId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String movieInputId;

  @Index(unique: true, replace: true)
  late String url;

  @Index()
  late String primaryTitle;

  late String originalTitle;

  @Index(composite: [
    CompositeIndex("primaryTitle"),
    CompositeIndex("originalTitle")
  ])
  late String type;

  late String description;
  late String primaryImage;
  late String contentRating;
  late int startYear;
  late int endYear;
  late String releaseDate;
  late List<String> interests;
  late List<String> countriesOfOrigin;
  late List<String> externalLinks;
  late List<String> spokenLanguages;
  late List<String> filmingLocations;
  final productionCompanyCollection = IsarLinks<ProductionCompanyCollection>();
  late int budget;
  late int grossWorldWide;
  late List<String> genres;
  late bool isAdult;
  late int runtimeMinutes;
  late double averageRating;
  late int numVotes;
}
