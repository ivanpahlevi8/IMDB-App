class SearchSerieQueryEntity {
  final bool isPrimaryTitle;
  final bool isOriginalTItle;
  final String? genre;
  final bool? isAdult;
  final int? averageRatingFrom;
  final int? averageRatingTo;
  final int? numVotesFrom;
  final int? numVotesTo;
  final int? startYearFrom;
  final int? startYearTo;
  final String? countriesOfOrigin;
  final String? spokenLanguages;

  const SearchSerieQueryEntity(
    this.isPrimaryTitle,
    this.isOriginalTItle,
    this.genre,
    this.isAdult,
    this.averageRatingFrom,
    this.averageRatingTo,
    this.numVotesFrom,
    this.numVotesTo,
    this.startYearFrom,
    this.startYearTo,
    this.countriesOfOrigin,
    this.spokenLanguages,
  );
}
