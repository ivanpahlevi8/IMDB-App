import 'package:imdb_apps/features/search-series/domain/entity/search_serie_item_entity.dart';

class SearchSerieListEntity {
  final List<SearchSerieItemEntity> allSerie;

  const SearchSerieListEntity({
    required this.allSerie,
  });
}
