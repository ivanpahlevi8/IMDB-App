import 'package:imdb_apps/features/search/domain/entity/language_entity.dart';

class LanguageModel extends LanguageEntity {
  LanguageModel({
    required super.languageCode,
    required super.languageLable,
  });

  factory LanguageModel.fromJson(Map<String, dynamic> json) {
    return LanguageModel(
      languageCode: json['alpha2'] ?? "",
      languageLable:
          List<String>.from((json['english'] ?? []) as List<dynamic>)[0],
    );
  }
}
