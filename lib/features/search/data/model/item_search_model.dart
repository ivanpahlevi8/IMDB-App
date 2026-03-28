import 'package:imdb_apps/features/search/domain/entity/item_search_entity.dart';

class ItemSearchModel extends ItemSearchEntity {
  ItemSearchModel({
    required super.id,
    required super.primaryTitle,
    required super.primaryImage,
    required super.description,
  });

  factory ItemSearchModel.fromJson(Map<String, dynamic> json) {
    return ItemSearchModel(
        id: json['id'] ?? "",
        primaryTitle: json['primaryTitle'] ?? "",
        primaryImage: json['primaryImage'] ?? "",
        description: json['description'] ?? "");
  }
}
