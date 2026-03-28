import 'package:imdb_apps/features/detail/data/model/person_model.dart';
import 'package:imdb_apps/features/detail/data/model/release_date_model.dart';
import 'package:imdb_apps/features/detail/domain/entitiy/detail_entitiy.dart';

class DetailModel extends DetailEntitiy {
  DetailModel(
      {required super.id,
      required super.url,
      required super.primaryTitle,
      required super.originalTitle,
      required super.type,
      required super.genres,
      required super.isAdult,
      required super.startYear,
      required super.endYear,
      required super.runtimeMinute,
      required super.averageRating,
      required super.numVotes,
      required super.description,
      required super.primaryImage,
      required super.contentRating,
      required super.releaseDate,
      required super.interests,
      required super.countriesOfOrigin,
      required super.externalLink,
      required super.spokenLanguages,
      required super.filmingLocations,
      required super.budget,
      required super.grossWorldWide,
      required super.directors,
      required super.writers,
      required super.cast});

  factory DetailModel.fromJson(Map<String, dynamic> json) {
    // get all directors
    List<PersonModel> allDirector =
        (json['directors'] as List<dynamic>).map((item) {
      return PersonModel.fromJson(item);
    }).toList();

    // get all writers
    List<PersonModel> alLWriters =
        (json['writers'] as List<dynamic>).map((item) {
      return PersonModel.fromJson(item);
    }).toList();

    // get all casts
    List<PersonModel> allCasts = (json['cast'] as List<dynamic>).map((item) {
      return PersonModel.fromJson(item);
    }).toList();

    print("Inside model trying to parse...");

    return DetailModel(
      id: json['id'] ?? "",
      url: json['url'] ?? "",
      primaryTitle: json['primaryTitle'] ?? "",
      originalTitle: json['originalTitle'] ?? "",
      type: json['type'] ?? "",
      genres: List<String>.from((json['genres'] ?? []) as List<dynamic>),
      isAdult: json['isAdult'] ?? false,
      startYear: json['startYear'] ?? 0,
      endYear: json['endYear'] ?? 0,
      runtimeMinute: json['runtimeMinutes'] ?? 0,
      averageRating: ((json['averageRating'] ?? 0.0) as num).toDouble(),
      numVotes: json['numVotes'] ?? 0,
      description: json['description'] ?? "",
      primaryImage: json['primaryImage'] ?? "",
      contentRating: json['contentRating'] ?? "",
      releaseDate: ReleaseDateModel(day: 0, month: 0, year: 0),
      interests: List<String>.from((json['interests'] ?? []) as List<dynamic>),
      countriesOfOrigin:
          List<String>.from((json['countriesOfOrigin'] ?? []) as List<dynamic>),
      externalLink:
          List<String>.from((json['externalLink'] ?? []) as List<dynamic>),
      spokenLanguages:
          List<String>.from((json['spokenLanguages'] ?? []) as List<dynamic>),
      filmingLocations:
          List<String>.from((json['filmingLocations'] ?? []) as List<dynamic>),
      budget: json['budget'] ?? 0,
      grossWorldWide: json['grossWorldwide'] ?? 0,
      directors: allDirector,
      writers: alLWriters,
      cast: allCasts,
    );
  }
}
