import 'package:imdb_apps/features/upcoming_serie_country/data/model/serie_item_model.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/entity/serie_list_item_entity.dart';

class SerieListItemModel extends SerieListItemEntity {
  SerieListItemModel({
    required super.date,
    required super.titles,
  });

  factory SerieListItemModel.fromJson(Map<String, dynamic> json) {
    // create list of serie item model
    List<SerieItemModel> allSerieItem =
        ((json['titles'] ?? []) as List<dynamic>).map((item) {
      return SerieItemModel.fromJson(item);
    }).toList();

    // return model
    return SerieListItemModel(
      date: json['dates'] ?? "",
      titles: allSerieItem,
    );
  }
}
