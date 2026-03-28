import 'package:imdb_apps/features/search/data/model/item_search_model.dart';
import 'package:imdb_apps/features/search/domain/entity/item_list_search_entitiy.dart';

class ItemListSearchModel extends ItemListSearchEntitiy {
  ItemListSearchModel({required super.allItems});

  factory ItemListSearchModel.fromJson(Map<String, dynamic> json) {
    List<ItemSearchModel> allItems =
        (json['results'] as List<dynamic>).map((item) {
      return ItemSearchModel.fromJson(item);
    }).toList();

    return ItemListSearchModel(allItems: allItems);
  }
}
