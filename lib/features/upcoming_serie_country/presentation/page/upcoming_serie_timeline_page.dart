import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/entity/serie_item_entity.dart';
import 'package:imdb_apps/features/upcoming_serie_country/presentation/provider/upcoming_serie_provider.dart';
import 'package:imdb_apps/features/upcoming_serie_country/presentation/widget/serie_timeline_tile_widget.dart';

class UpcomingSerieTimelinePage extends ConsumerStatefulWidget {
  final String nationId;
  const UpcomingSerieTimelinePage({
    super.key,
    required this.nationId,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _UpcomingMoviePageState();
}

class _UpcomingMoviePageState extends ConsumerState<UpcomingSerieTimelinePage> {
  void initState() {
    super.initState();

    Future.microtask(() {
      ref
          .read(upcomingSerieProviderProvider.notifier)
          .getData(nationId: widget.nationId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final dataUpcoming = ref.watch(upcomingSerieProviderProvider);
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text("Upcoming TV Serie"),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Opacity(
            opacity: 0.7,
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/background.jpg"),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                children: [
                  Expanded(
                    child: dataUpcoming.when(data: (data) {
                      // get combined data
                      List<SerieItemEntity> allMovie = [];

                      for (int i = 0; i < data.allUpcomiongSerie.length; i++) {
                        allMovie.addAll(data.allUpcomiongSerie[i].titles);
                      }

                      return ListView.builder(
                        itemCount: allMovie.length,
                        itemBuilder: (context, index) {
                          SerieItemEntity getItemSerie = allMovie[index];
                          return SerieTimelineTileWidget(
                              itemSerie: getItemSerie);
                        },
                      );
                    }, error: (error, stackTrace) {
                      return Center(
                        child: Text("Error happen : ${error.toString()}"),
                      );
                    }, loading: () {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
