import 'package:equatable/equatable.dart';

class FilterEntity extends Equatable {
  final bool? isOriginalTitle;
  final bool? isPrimaryTitle;
  final String? genre;
  final bool? isAdult;
  final double? averageRatingFrom;
  final double? averageRatingTo;
  final int? numVotesFrom;
  final int? numVotesTo;
  final int? startYearFrom;
  final int? startYearTo;
  final String? countriesOfOrigin;
  final String? spokenLanguage;

  const FilterEntity({
    this.isOriginalTitle,
    this.isPrimaryTitle,
    this.genre,
    this.isAdult,
    this.averageRatingFrom,
    this.averageRatingTo,
    this.numVotesFrom,
    this.numVotesTo,
    this.startYearFrom,
    this.startYearTo,
    this.countriesOfOrigin,
    this.spokenLanguage,
  });

  @override
  List<Object?> get props => [
        isOriginalTitle,
        isPrimaryTitle,
        genre,
        isAdult,
        averageRatingFrom,
        averageRatingTo,
        numVotesFrom,
        numVotesTo,
        startYearFrom,
        startYearTo,
        countriesOfOrigin,
        spokenLanguage,
      ];
}
