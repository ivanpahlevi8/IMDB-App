import 'package:flutter/material.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/entity/serie_item_entity.dart';
import 'package:imdb_apps/features/upcoming_serie_country/presentation/widget/serie_card_widget.dart';
import 'package:timeline_tile/timeline_tile.dart';

class SerieTimelineTileWidget extends StatelessWidget {
  final SerieItemEntity itemSerie;

  const SerieTimelineTileWidget({
    super.key,
    required this.itemSerie,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: TimelineTile(
          indicatorStyle: IndicatorStyle(
            width: 30,
            height: 30,
            color: Colors.green,
            indicator: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.green,
                ),
                child: const SizedBox()),
          ),
          afterLineStyle: LineStyle(
            thickness: 1,
            color: Colors.green,
          ),
          beforeLineStyle: LineStyle(
            thickness: 1,
            color: Colors.green,
          ),
          endChild: SerieCardWidget(
            itemSerie: itemSerie,
          )),
    );
  }
}
