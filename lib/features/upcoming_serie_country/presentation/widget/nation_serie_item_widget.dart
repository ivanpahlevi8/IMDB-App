import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NationSerieItemWidget extends StatelessWidget {
  final String countryCodeName;
  final String lableName;
  final String imageUrl;

  const NationSerieItemWidget({
    super.key,
    required this.countryCodeName,
    required this.lableName,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Uri url = Uri(
            path: "/upcoming-serie/detail",
            queryParameters: {'nationId': countryCodeName});

        GoRouter.of(context).push(url.toString());
      },
      borderRadius:
          BorderRadius.circular(8), // Matches the container border radius
      splashColor: Colors.grey.withOpacity(0.3), // Ripple effect color
      highlightColor:
          Colors.grey.withOpacity(0.1), // Background effect when pressed
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 60,
              width: 80,
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  image: DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  )),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                lableName,
                maxLines: 2,
              ),
            )
          ],
        ),
      ),
    );
  }
}
