import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SerieCardWidget extends StatelessWidget {
  final String title;
  final double rating;
  final String movieImage;
  final String id;
  final Function saveItem;

  const SerieCardWidget(
      {super.key,
      required this.title,
      required this.rating,
      required this.movieImage,
      required this.id,
      required this.saveItem});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.9,
      child: Container(
        padding: EdgeInsets.all(4),
        height: 350,
        width: 230,
        margin: EdgeInsets.only(left: 12, top: 10, right: 12, bottom: 10),
        decoration: BoxDecoration(
          color: Colors.black45,
          image: DecorationImage(
            image: NetworkImage(movieImage),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5), // Shadow color
              blurRadius: 8,
              offset: Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.star,
                      color: Colors.yellowAccent,
                    ),
                    const SizedBox(
                      width: 4,
                    ),
                    Text(
                      "$rating",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
                TextButton(
                    onPressed: () {
                      GoRouter.of(context).push(
                          Uri(path: "/detail", queryParameters: {'id': id})
                              .toString());
                    },
                    child: Text(
                      "More Info...",
                      style: TextStyle(color: Colors.redAccent),
                    ))
              ],
            ),
            TextButton(
                onPressed: () {
                  saveItem();
                },
                child: Text(
                  "Save...",
                  style: TextStyle(
                    color: Colors.redAccent,
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
