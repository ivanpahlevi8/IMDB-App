import 'package:imdb_apps/features/search/data/model/country_model.dart';
import 'package:imdb_apps/features/search/domain/entity/country_list_entity.dart';

class CountryListModel extends CountryListEntity {
  CountryListModel({required super.allCountry});

  factory CountryListModel.fromJson(List<dynamic> json) {
    List<CountryModel> allCountry = json.map((item) {
      return CountryModel.fromJson(item);
    }).toList();

    return CountryListModel(allCountry: allCountry);
  }
}
