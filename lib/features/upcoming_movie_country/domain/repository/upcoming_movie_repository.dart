import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/upcoming_movie_list_entitiy.dart';

abstract class UpcomingMovieRepository {
  Future<Either<Failure, UpcomingMovieListEntitiy>> getAllUpcomingMovie(
      {required String nationId});
}
