import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search-series/domain/entity/search_serie_list_entity.dart';
import 'package:imdb_apps/features/search-series/domain/entity/search_serie_query_entity.dart';
import 'package:imdb_apps/features/search-series/domain/repository/search_serie_repository.dart';

class SearchSerieUsecase {
  // create instance of repositoru
  final SearchSerieRepository searchSerieRepository;

  const SearchSerieUsecase({required this.searchSerieRepository});

  Future<Either<Failure, SearchSerieListEntity>> searchSerie(
      SearchSerieQueryEntity query, String title) async {
    return await searchSerieRepository.searchSerie(query, title);
  }
}
