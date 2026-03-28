import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/upcoming_serie_country/data/datasource/upcoming_serie_remote_datasource.dart';
import 'package:imdb_apps/features/upcoming_serie_country/data/repository/upcoming_serie_repository_impl.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/entity/upcoming_serie_entity.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/usecase/upcoming_serie_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'upcoming_serie_provider.g.dart';

@riverpod
class UpcomingSerieProvider extends _$UpcomingSerieProvider {
  @override
  Future<UpcomingSerieEntity> build() async {
    return UpcomingSerieEntity(allUpcomiongSerie: []);
  }

  Future<void> getData({required String nationId}) async {
    state = AsyncValue.loading();

    try {
      UpcomingSerieEntity data = await search(nationId);
      state = AsyncValue.data(data);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<UpcomingSerieEntity> search(String nationId) async {
    // create instance of datasource
    UpcomingMovieRemoteDatasourceImpl upcomingSerieRemoteDatasource =
        UpcomingMovieRemoteDatasourceImpl(dio: Dio());

    // create instance of repository
    UpcomingSerieRepositoryImpl upcomingSerieRepositoryImpl =
        UpcomingSerieRepositoryImpl(
            upcomingSerieRemoteDatasource: upcomingSerieRemoteDatasource);

    // create instance of usecase
    UpcomingSerieUsecase upcomingSerieUsecase = UpcomingSerieUsecase(
        upcomingSerieRepository: upcomingSerieRepositoryImpl);

    // get data
    Either<Failure, UpcomingSerieEntity> data =
        await upcomingSerieUsecase.getUpcomingSerie(nationId: nationId);

    // return data
    return data.fold((error) {
      throw Exception(
          ["Error happen when getting data from usecase in upcoming serie"]);
    }, (data) {
      return data;
    });
  }
}
