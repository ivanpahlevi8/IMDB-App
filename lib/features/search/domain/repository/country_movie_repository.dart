import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search/domain/entity/country_list_entity.dart';

abstract class CountryMovieRepository {
  Future<Either<Failure, CountryListEntity>> getCountryMovie({
    required int startPage,
    required int numPage,
  });
}
