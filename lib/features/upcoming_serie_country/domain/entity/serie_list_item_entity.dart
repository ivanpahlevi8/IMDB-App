import 'package:imdb_apps/features/upcoming_serie_country/domain/entity/serie_item_entity.dart';

class SerieListItemEntity {
  final String date;
  final List<SerieItemEntity> titles;

  const SerieListItemEntity({
    required this.date,
    required this.titles,
  });
}
