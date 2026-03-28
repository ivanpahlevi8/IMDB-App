import 'package:imdb_apps/features/movie/data/collections/production_company_collection.dart';
import 'package:isar/isar.dart';

part 'serie_collection.g.dart';

@Collection()
class SerieCollection {
  Id? id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String serieId;

  late String url;
  late String primaryTitle;
  late String originalTitle;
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
  final productionCompanies = IsarLinks<ProductionCompanyCollection>();
  late int budget;
  late int grossWorldWide;
  late List<String> genres;
  late bool isAdult;
  late int runtimeMinutes;
  late double averageRating;
  late int numVotes;
}
