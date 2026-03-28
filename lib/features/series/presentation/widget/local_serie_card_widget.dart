import 'dart:io';

import 'package:flutter/material.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_entities.dart';

class LocalSerieCardWidget extends StatelessWidget {
  final SerieEntities serieEntities;
  final Function clickFunc;
  const LocalSerieCardWidget({
    super.key,
    required this.serieEntities,
    required this.clickFunc,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        clickFunc();
      },
      child: Container(
        margin: EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 4,
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.black,
            width: 2,
          ),
          borderRadius: BorderRadius.all(
            Radius.circular(8),
          ),
        ),
        child: Row(
          children: [
            Container(
              height: 180,
              width: 120,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: FileImage(File(serieEntities.primaryImage)),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(6),
                  bottomLeft: Radius.circular(6),
                ),
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    serieEntities.primaryTitle,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Divider(
                    thickness: 2,
                    color: Colors.black45,
                  ),
                  Text(
                    serieEntities.originalTitle,
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    serieEntities.description,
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
