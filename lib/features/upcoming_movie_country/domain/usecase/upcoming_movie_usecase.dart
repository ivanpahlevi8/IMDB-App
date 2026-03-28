import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/upcoming_movie_country/data/repository/upcoming_movie_repository_impl.dart';
import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/upcoming_movie_list_entitiy.dart';

class UpcomingMovieUsecase {
  // create instance of repositoru
  final UpcomingMovieRepositoryImpl upcomingMovieRepositoryImpl;

  const UpcomingMovieUsecase({required this.upcomingMovieRepositoryImpl});

  Future<Either<Failure, UpcomingMovieListEntitiy>> getUpcomingMovie(
      {required String nationId}) async {
    return await upcomingMovieRepositoryImpl.getAllUpcomingMovie(
        nationId: nationId);
  }
}
