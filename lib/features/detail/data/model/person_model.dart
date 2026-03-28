import 'package:imdb_apps/features/detail/domain/entitiy/person_entitiy.dart';

class PersonModel extends PersonEntitiy {
  PersonModel({
    required super.id,
    required super.url,
    required super.fullName,
  });

  factory PersonModel.fromJson(Map<String, dynamic> json) {
    return PersonModel(
      id: json['id'] ?? "",
      url: json['url'] ?? "",
      fullName: json['fullName'] ?? "",
    );
  }
}
