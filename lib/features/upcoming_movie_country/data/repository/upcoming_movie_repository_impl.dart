import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/upcoming_movie_country/data/datasource/upcoming_movie_remote_datasource.dart';
import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/upcoming_movie_list_entitiy.dart';
import 'package:imdb_apps/features/upcoming_movie_country/domain/repository/upcoming_movie_repository.dart';

class UpcomingMovieRepositoryImpl implements UpcomingMovieRepository {
  // create instance remote datasource
  final UpcomingMovieRemoteDatasourceImpl upcomingMovieRemoteDatasourceImpl;

  const UpcomingMovieRepositoryImpl(
      {required this.upcomingMovieRemoteDatasourceImpl});

  @override
  Future<Either<Failure, UpcomingMovieListEntitiy>> getAllUpcomingMovie(
      {required String nationId}) async {
    try {
      // get data
      final data = await upcomingMovieRemoteDatasourceImpl.getUpcomingMovies(
          nationId: nationId);

      return Right(data);
    } on ServerException {
      return Left(ServerFailure(
          errorMessage:
              "Error when getting upcoming movie on nation id : $nationId"));
    }
  }
}
