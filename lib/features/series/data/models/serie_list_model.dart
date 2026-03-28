import 'package:imdb_apps/features/series/data/models/serie_model.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_list_entities.dart';

class SerieListModel extends SerieListEntities {
  SerieListModel({required super.allSeries});

  factory SerieListModel.fromJson(List<dynamic> json) {
    List<SerieModel> allSerie = json.map((data) {
      return SerieModel.fromJson(data);
    }).toList();

    return SerieListModel(allSeries: allSerie);
  }
}
