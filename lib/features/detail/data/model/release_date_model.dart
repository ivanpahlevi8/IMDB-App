import 'package:imdb_apps/features/detail/domain/entitiy/release_date_entity.dart';

class ReleaseDateModel extends ReleaseDateEntity {
  ReleaseDateModel({
    required super.day,
    required super.month,
    required super.year,
  });

  factory ReleaseDateModel.fromJson(Map<String, dynamic> json) {
    return ReleaseDateModel(
      day: json['day'],
      month: json['month'],
      year: json['year'],
    );
  }
}
