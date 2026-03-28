import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/entity/upcoming_serie_entity.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/repository/upcoming_serie_repository.dart';

class UpcomingSerieUsecase {
  // create instance of upcoming serie repository
  final UpcomingSerieRepository upcomingSerieRepository;

  const UpcomingSerieUsecase({required this.upcomingSerieRepository});

  Future<Either<Failure, UpcomingSerieEntity>> getUpcomingSerie(
      {required String nationId}) async {
    return await upcomingSerieRepository.getUpcomingSerie(nationId: nationId);
  }
}
