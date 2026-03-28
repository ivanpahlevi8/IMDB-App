import 'package:imdb_apps/features/search/data/model/language_model.dart';
import 'package:imdb_apps/features/search/domain/entity/language_list_entity.dart';

class LanguageListModel extends LanguageListEntity {
  LanguageListModel({required super.allLanguage});

  factory LanguageListModel.fromJson(List<dynamic> json) {
    List<LanguageModel> allLanguage = json.map((item) {
      return LanguageModel.fromJson(item);
    }).toList();

    return LanguageListModel(allLanguage: allLanguage);
  }
}
