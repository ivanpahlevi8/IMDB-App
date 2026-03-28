import 'package:imdb_apps/features/upcoming_serie_country/data/model/serie_list_item_model.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/entity/upcoming_serie_entity.dart';

class UpcomingSerieModel extends UpcomingSerieEntity {
  UpcomingSerieModel({
    required super.allUpcomiongSerie,
  });

  factory UpcomingSerieModel.fromJson(List<dynamic> json) {
    // create list of upcoming serie
    List<SerieListItemModel> upcomingSerie = json.map((item) {
      return SerieListItemModel.fromJson(item);
    }).toList();

    return UpcomingSerieModel(allUpcomiongSerie: upcomingSerie);
  }
}
