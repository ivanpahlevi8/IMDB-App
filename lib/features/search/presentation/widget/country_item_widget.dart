import 'package:flutter/material.dart';

class CountryItemWidget extends StatelessWidget {
  final String countryCodeName;
  final String lableName;
  final String imageUrl;
  final Function(String countrySelection, String lableSelection) callback;

  const CountryItemWidget({
    super.key,
    required this.countryCodeName,
    required this.lableName,
    required this.imageUrl,
    required this.callback,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        callback(countryCodeName, lableName);
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.black12,
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 40,
              width: 60,
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  image: DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  )),
            ),
            const SizedBox(
              width: 6,
            ),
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
