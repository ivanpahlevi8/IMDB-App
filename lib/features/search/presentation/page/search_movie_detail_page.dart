import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imdb_apps/features/detail/presentation/provider/detail_provider.dart';

class SearchMovieDetailPage extends ConsumerStatefulWidget {
  final String id;
  const SearchMovieDetailPage({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<SearchMovieDetailPage> createState() =>
      _SearchMovieDetailPageState();
}

class _SearchMovieDetailPageState extends ConsumerState<SearchMovieDetailPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(detailProvider.notifier).searchData(id: widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final detailData = ref.watch(detailProvider);
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(kToolbarHeight),
          child: AppBar(
            title: Text("Detail"),
            centerTitle: true,
            backgroundColor: Colors.transparent, // Transparent AppBar
            elevation: 0,
          ),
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
              child: detailData.when(data: (data) {
                if (data == null) {
                  return Column(
                    children: [
                      Expanded(
                          child: Center(
                        child: CircularProgressIndicator(),
                      ))
                    ],
                  );
                }
                return Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          height: 600,
                          decoration: BoxDecoration(
                            color: Colors.black45,
                            image: DecorationImage(
                              image: data.primaryImage != ""
                                  ? NetworkImage(data.primaryImage)
                                  : AssetImage("assets/images/null-image.png"),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.all(
                              Radius.circular(12),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black
                                    .withOpacity(0.5), // Shadow color
                                blurRadius: 8,
                                offset: Offset(2, 4),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        Container(
                          padding: EdgeInsets.only(
                              left: 16, top: 8, right: 16, bottom: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(
                              Radius.circular(12),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black
                                    .withOpacity(0.5), // Shadow color
                                blurRadius: 8,
                                offset: Offset(2, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    data.primaryTitle,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 22,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Divider(
                                    thickness: 2,
                                    color: Colors.black54,
                                    indent: 50,
                                    endIndent: 50,
                                  ),
                                  Text(
                                    data.originalTitle,
                                    style: TextStyle(
                                      color: Colors.black87,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 12,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      RatingBar.builder(
                                        tapOnlyMode: true,
                                        ignoreGestures: true,
                                        initialRating: data.averageRating,
                                        minRating: 1,
                                        maxRating: 10,
                                        direction: Axis.horizontal,
                                        allowHalfRating: true,
                                        itemCount: 10,
                                        itemPadding:
                                            EdgeInsets.symmetric(horizontal: 2),
                                        itemSize: 20,
                                        itemBuilder: (context, _) => Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                        ),
                                        onRatingUpdate: (rating) {},
                                      ),
                                      const SizedBox(
                                        width: 4,
                                      ),
                                      Text(
                                        "${data.averageRating} / 10",
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              const SizedBox(
                                height: 18,
                              ),
                              Text(
                                data.description,
                                textAlign: TextAlign.justify,
                                style: TextStyle(
                                  fontSize: 16,
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }, error: (error, stackTrace) {
                return Column(
                  children: [
                    Expanded(
                        child: Center(
                      child: Text(error.toString()),
                    ))
                  ],
                );
              }, loading: () {
                return Column(
                  children: [
                    Expanded(
                        child: Center(
                      child: CircularProgressIndicator(),
                    ))
                  ],
                );
              }),
            )
          ],
        ));
  }
}
