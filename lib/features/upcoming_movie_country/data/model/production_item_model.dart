import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/production_item_entity.dart';

class ProductionItemModel extends ProductionItemEntity {
  ProductionItemModel({
    required super.id,
    required super.companyName,
  });

  factory ProductionItemModel.fromJson(Map<String, dynamic> json) {
    return ProductionItemModel(
      id: json['id'] ?? "",
      companyName: json['name'] ?? "",
    );
  }
}
