import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/entity/upcoming_serie_entity.dart';

abstract class UpcomingSerieRepository {
  Future<Either<Failure, UpcomingSerieEntity>> getUpcomingSerie(
      {required String nationId});
}
