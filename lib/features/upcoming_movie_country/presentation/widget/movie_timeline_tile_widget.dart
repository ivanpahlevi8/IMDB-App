import 'package:flutter/material.dart';
import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/item_movie_entitiy.dart';
import 'package:imdb_apps/features/upcoming_movie_country/presentation/widget/movie_card_widget.dart';
import 'package:timeline_tile/timeline_tile.dart';

class MovieTimelineTileWidget extends StatelessWidget {
  final ItemMovieEntitiy itemMovie;

  const MovieTimelineTileWidget({
    super.key,
    required this.itemMovie,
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
          endChild: MovieCardWidget(
            itemMovie: itemMovie,
          )),
    );
  }
}
