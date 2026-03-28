import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search-series/domain/entity/search_serie_list_entity.dart';
import 'package:imdb_apps/features/search-series/domain/entity/search_serie_query_entity.dart';

abstract class SearchSerieRepository {
  Future<Either<Failure, SearchSerieListEntity>> searchSerie(
      SearchSerieQueryEntity query, String title);
}
