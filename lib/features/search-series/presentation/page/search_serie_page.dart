import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imdb_apps/features/search-series/domain/entity/search_serie_item_entity.dart';
import 'package:imdb_apps/features/search-series/presentation/provider/search_serie_provider.dart';
import 'package:imdb_apps/features/search/presentation/widget/item_list_widget.dart';

class SearchSeriePage extends ConsumerStatefulWidget {
  const SearchSeriePage({super.key});

  @override
  ConsumerState<SearchSeriePage> createState() => _SearchSeriePageState();
}

class _SearchSeriePageState extends ConsumerState<SearchSeriePage> {
  final TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final searchValue = ref.watch(searchSerieProvider);

    return Stack(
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
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        onSubmitted: (text) {
                          ref
                              .read(searchSerieProvider.notifier)
                              .searchSeries(text);
                        },
                        controller: _controller,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: Icon(Icons.search),
                          hintText: 'Search Series...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                                BorderSide(width: 1, color: Colors.grey),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 10, horizontal: 15),
                        ),
                      ),
                    ),
                    IconButton(
                      padding: EdgeInsets.all(1),
                      onPressed: () {
                        GoRouter.of(context).push("/search-serie/filter");
                      },
                      icon: Icon(
                        Icons.filter_list_alt,
                        size: 48,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                searchValue.when(data: (data) {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: data.allSerie.length,
                      itemBuilder: (context, index) {
                        SearchSerieItemEntity getItem = data.allSerie[index];
                        return ItemListWidget(
                          id: getItem.id,
                          movieTitle: getItem.primaryTitle,
                          imageUrl: getItem.primaryImage,
                          movieDescription: getItem.description,
                        );
                      },
                    ),
                  );
                }, error: (error, stackTrace) {
                  return Expanded(
                      child: Center(
                    child: Text("An Error Happen : ${error.toString()}"),
                  ));
                }, loading: () {
                  return Expanded(
                      child: Center(
                    child: CircularProgressIndicator(),
                  ));
                }),
              ],
            ),
          ),
        )
      ],
    );
  }
}
