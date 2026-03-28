import 'package:isar/isar.dart';

part 'production_company_collection.g.dart';

@Collection()
class ProductionCompanyCollection {
  Id? productionCompanyId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String companyInputId;

  @Index()
  late String companyName;
}
