import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search/data/repository/country_movie_repository_impl.dart';
import 'package:imdb_apps/features/search/domain/entity/country_list_entity.dart';

class CountryMovieUsecase {
  // create instance of repository
  final CountryMovieRepositoryImpl countryMovieRepositoryImpl;

  const CountryMovieUsecase({required this.countryMovieRepositoryImpl});

  Future<Either<Failure, CountryListEntity>> getCountryMovie({
    required int startPage,
    required int numPage,
  }) async {
    return await countryMovieRepositoryImpl.getCountryMovie(
      startPage: startPage,
      numPage: numPage,
    );
  }
}
