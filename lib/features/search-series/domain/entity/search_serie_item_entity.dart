class SearchSerieItemEntity {
  final String id;
  final String primaryTitle;
  final String originalTitle;
  final String type;
  final String description;
  final String primaryImage;
  final String contentRating;
  final bool isAdult;
  final String releaseDate;
  final int startYear;
  final int endYear;
  final int runTimeMinutes;
  final List<String> genres;
  final List<String> interests;
  final List<String> countriesOfOrigin;
  final List<String> externalLinks;
  final List<String> spokenLanguages;
  final List<String> filmingLocation;
  final List<String> originalLanguage;
  final int budget;
  final int grossWorldWide;
  final double averageRating;
  final int numVotes;

  const SearchSerieItemEntity({
    required this.id,
    required this.primaryTitle,
    required this.originalTitle,
    required this.type,
    required this.description,
    required this.primaryImage,
    required this.contentRating,
    required this.isAdult,
    required this.releaseDate,
    required this.startYear,
    required this.endYear,
    required this.runTimeMinutes,
    required this.genres,
    required this.interests,
    required this.countriesOfOrigin,
    required this.externalLinks,
    required this.spokenLanguages,
    required this.filmingLocation,
    required this.originalLanguage,
    required this.budget,
    required this.grossWorldWide,
    required this.averageRating,
    required this.numVotes,
  });
}
