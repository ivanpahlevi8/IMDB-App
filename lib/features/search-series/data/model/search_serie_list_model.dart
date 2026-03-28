import 'package:imdb_apps/features/search-series/data/model/search_serie_item_model.dart';
import 'package:imdb_apps/features/search-series/domain/entity/search_serie_list_entity.dart';

class SearchSerieListModel extends SearchSerieListEntity {
  SearchSerieListModel({
    required super.allSerie,
  });

  factory SearchSerieListModel.fromJson(List<dynamic> data) {
    // create all serie list
    List<SearchSerieItemModel> allSerie = data.map((item) {
      return SearchSerieItemModel.fromJson(item);
    }).toList();

    return SearchSerieListModel(allSerie: allSerie);
  }
}
