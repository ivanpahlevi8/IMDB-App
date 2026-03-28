import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search/data/datasource/country_movie_remote_datasource.dart';
import 'package:imdb_apps/features/search/domain/entity/country_list_entity.dart';
import 'package:imdb_apps/features/search/domain/repository/country_movie_repository.dart';

class CountryMovieRepositoryImpl implements CountryMovieRepository {
  // create instance of datasource
  final CountryMovieRemoteDatasourceImpl countryMovieRemoteDatasourceImpl;

  const CountryMovieRepositoryImpl(
      {required this.countryMovieRemoteDatasourceImpl});

  @override
  Future<Either<Failure, CountryListEntity>> getCountryMovie({
    required int startPage,
    required int numPage,
  }) async {
    try {
      final data = await countryMovieRemoteDatasourceImpl.getAllCountry(
          startPage: startPage, numPage: numPage);

      return Right(data);
    } on ServerException {
      return Left(
          ServerFailure(errorMessage: "Error when getting all country"));
    }
  }
}
