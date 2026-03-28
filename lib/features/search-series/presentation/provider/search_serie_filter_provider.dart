import 'package:imdb_apps/features/search-series/domain/entity/search_serie_query_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_serie_filter_provider.g.dart';

@riverpod
class SearchSerieFilter extends _$SearchSerieFilter {
  @override
  SearchSerieQueryEntity build() {
    return SearchSerieQueryEntity(
      false,
      false,
      null,
      null,
      null,
      null,
      null,
      null,
      null,
      null,
      null,
      null,
    );
  }

  void setFilter(SearchSerieQueryEntity query) {
    state = SearchSerieQueryEntity(
      query.isPrimaryTitle,
      query.isOriginalTItle,
      query.genre,
      query.isAdult,
      query.averageRatingFrom,
      query.averageRatingTo,
      query.numVotesFrom,
      query.numVotesTo,
      query.startYearFrom,
      query.startYearTo,
      query.countriesOfOrigin,
      query.spokenLanguages,
    );
  }
}
