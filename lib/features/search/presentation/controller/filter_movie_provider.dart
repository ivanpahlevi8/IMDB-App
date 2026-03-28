import 'package:imdb_apps/features/search/domain/entity/filter_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'filter_movie_provider.g.dart';

@riverpod
class FilterMovie extends _$FilterMovie {
  @override
  FilterEntity build() {
    return FilterEntity();
  }

  void setFilter(FilterEntity newFilter) {
    print("Old State: $state");
    print("New State: $newFilter");

    if (state == newFilter) {
      print("State is the same, not updating.");
    } else {
      state = newFilter;
      print("State updated successfully. $state");
    }
    // state = FilterEntity(
    //     isOriginalTitle: newFilter.isOriginalTitle,
    //     isPrimaryTitle: newFilter.isPrimaryTitle,
    //     genre: newFilter.genre,
    //     isAdult: newFilter.isAdult,
    //     averageRatingFrom: newFilter.averageRatingFrom,
    //     averageRatingTo: newFilter.averageRatingTo,
    //     numVotesFrom: newFilter.numVotesFrom,
    //     numVotesTo: newFilter.numVotesTo,
    //     startYearFrom: newFilter.startYearFrom,
    //     startYearTo: newFilter.startYearTo,
    //     countriesOfOrigin: newFilter.countriesOfOrigin,
    //     spokenLanguage: newFilter.spokenLanguage);
  }
}
