import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/upcoming_movie_country/data/datasource/upcoming_movie_remote_datasource.dart';
import 'package:imdb_apps/features/upcoming_movie_country/data/repository/upcoming_movie_repository_impl.dart';
import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/upcoming_movie_list_entitiy.dart';
import 'package:imdb_apps/features/upcoming_movie_country/domain/usecase/upcoming_movie_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'upcoming_movie_provider.g.dart';

@riverpod
class UpcomingMovieProvider extends _$UpcomingMovieProvider {
  @override
  Future<UpcomingMovieListEntitiy> build() async {
    return UpcomingMovieListEntitiy(allUpcomingMovie: []);
  }

  Future<void> getData({required String nationId}) async {
    state = AsyncValue.loading();

    try {
      // get data
      UpcomingMovieListEntitiy data = await search(nationId: nationId);

      // return data
      state = AsyncValue.data(data);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<UpcomingMovieListEntitiy> search({required String nationId}) async {
    // create instance of datasource
    UpcomingMovieRemoteDatasourceImpl upcomingMovieRemoteDatasourceImpl =
        UpcomingMovieRemoteDatasourceImpl(dio: Dio());

    // create instace of repository impl
    UpcomingMovieRepositoryImpl upcomingMovieRepositoryImpl =
        UpcomingMovieRepositoryImpl(
            upcomingMovieRemoteDatasourceImpl:
                upcomingMovieRemoteDatasourceImpl);

    // create instance of usecase
    UpcomingMovieUsecase upcomingMovieUsecase = UpcomingMovieUsecase(
        upcomingMovieRepositoryImpl: upcomingMovieRepositoryImpl);

    // get data
    Either<Failure, UpcomingMovieListEntitiy> data =
        await upcomingMovieUsecase.getUpcomingMovie(nationId: nationId);

    return data.fold((error) {
      return UpcomingMovieListEntitiy(allUpcomingMovie: []);
    }, (data) {
      return data;
    });
  }
}
