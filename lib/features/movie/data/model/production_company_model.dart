import 'package:imdb_apps/features/movie/domain/entities/production_company_entitity.dart';

class ProductionCompanyModel extends ProductionCompanyEntitity {
  ProductionCompanyModel(
      {required super.companyId, required super.companyName});

  factory ProductionCompanyModel.fromJson(Map<String, dynamic> json) {
    return ProductionCompanyModel(
      companyId: json['id'],
      companyName: json['name'],
    );
  }
}
