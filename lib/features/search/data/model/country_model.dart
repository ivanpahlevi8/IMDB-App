import 'package:imdb_apps/features/search/domain/entity/country_entity.dart';

class CountryModel extends CountryEntity {
  CountryModel(
      {required super.countryCode,
      required super.countryLable,
      required super.countryImage});

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      countryCode: json['iso2_code'] ?? "",
      countryLable: json['label_en'],
      countryImage:
          "https://flagsapi.com/${json['iso2_code'] ?? ""}/shiny/64.png",
    );
  }
}
