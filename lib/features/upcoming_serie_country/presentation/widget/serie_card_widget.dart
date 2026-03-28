import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/entity/serie_item_entity.dart';

class SerieCardWidget extends StatelessWidget {
  final SerieItemEntity itemSerie;
  const SerieCardWidget({
    super.key,
    required this.itemSerie,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        GoRouter.of(context)
            .push("/upcoming-serie/serie-detail", extra: itemSerie);
      },
      borderRadius:
          BorderRadius.circular(8), // Matches the container border radius
      splashColor: Colors.grey.withOpacity(0.3), // Ripple effect color
      highlightColor: Colors.grey.withOpacity(0.1),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4, horizontal: 4),
        padding: EdgeInsets.only(right: 2),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(8)),
          border: Border.all(color: Colors.black87),
        ),
        child: Row(
          children: [
            Container(
              width: 102,
              height: 164,
              decoration: BoxDecoration(
                color: Colors.black12,
                image: DecorationImage(
                  image: itemSerie.primaryImage != ""
                      ? NetworkImage(itemSerie.primaryImage)
                      : AssetImage("assets/images/null-image.png"),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
              ),
            ),
            const SizedBox(
              width: 4,
            ),
            Expanded(
              child: Column(
                children: [
                  Column(
                    children: [
                      Text(
                        itemSerie.primaryTitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Divider(
                        thickness: 1.5,
                        color: Colors.black54,
                      ),
                      Text(
                        itemSerie.originalTitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 14,
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text("Release Date"),
                      Text(" : "),
                      Expanded(
                        child: Text(
                          maxLines: 2,
                          itemSerie.releaseDate != ""
                              ? itemSerie.releaseDate
                              : "Release soon",
                          style: TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
