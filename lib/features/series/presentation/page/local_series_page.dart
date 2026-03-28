import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imdb_apps/features/series/presentation/provider/top_serie_local_provider.dart';
import 'package:imdb_apps/features/series/presentation/widget/local_serie_card_widget.dart';
import 'package:go_router/go_router.dart';

class LocalSeriesPage extends ConsumerStatefulWidget {
  const LocalSeriesPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _LocalSeriesPageState();
}

class _LocalSeriesPageState extends ConsumerState<LocalSeriesPage> {
  @override
  Widget build(BuildContext context) {
    var localSerie = ref.watch(topSerieLocalProviderProvider);

    return Stack(children: [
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
        child: Container(
          padding: EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Downloaded Series",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600),
              ),
              const SizedBox(
                height: 12,
              ),
              Expanded(
                child: localSerie.when(data: (data) {
                  return ListView.builder(
                    itemCount: data.allSeries.length,
                    itemBuilder: (context, index) {
                      // get item
                      var getItem = data.allSeries[index];

                      return LocalSerieCardWidget(
                        serieEntities: getItem,
                        clickFunc: () {
                          GoRouter.of(context)
                              .push("/local-serie/detail", extra: getItem);
                        },
                      );
                    },
                  );
                }, error: (error, stackTrace) {
                  return Center(
                    child: Text("Error happen : $error"),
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
    ]);
  }
}
