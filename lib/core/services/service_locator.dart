import 'package:get_it/get_it.dart';
import 'package:imdb_apps/features/series/data/collection/serie_collection.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:imdb_apps/features/movie/data/collections/movie_collection.dart';
import 'package:imdb_apps/features/movie/data/collections/production_company_collection.dart';

final GetIt sl = GetIt.instance; // Service locator instance

Future<void> setupServiceLocator() async {
  // Initialize Isar only once
  final dir = await getApplicationSupportDirectory();
  final isar = await Isar.open(
    [
      MovieCollectionSchema,
      ProductionCompanyCollectionSchema,
      SerieCollectionSchema
    ],
    directory: dir.path,
  );

  // Register Isar instance in GetIt
  sl.registerSingleton<Isar>(isar);
}
