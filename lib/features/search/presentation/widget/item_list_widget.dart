import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ItemListWidget extends StatelessWidget {
  final String id;
  final String movieTitle;
  final String imageUrl;
  final String movieDescription;
  const ItemListWidget({
    super.key,
    required this.id,
    required this.movieTitle,
    required this.imageUrl,
    required this.movieDescription,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Uri urlUri =
            Uri(path: "/search-movie/detail", queryParameters: {'id': id});

        GoRouter.of(context).push(urlUri.toString());
      },
      child: Container(
        padding: EdgeInsets.only(right: 4),
        margin: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(8),
            ),
            color: Colors.white,
            border: Border.all(
              color: Colors.black87,
            )),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 90,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
                image: DecorationImage(
                  image: imageUrl != ""
                      ? NetworkImage(
                          imageUrl,
                        )
                      : AssetImage("assets/images/null-image.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(
              width: 4,
            ),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(movieTitle),
                Text(
                  movieDescription,
                  maxLines: 3,
                  textAlign: TextAlign.justify,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ))
          ],
        ),
      ),
    );
  }
}
