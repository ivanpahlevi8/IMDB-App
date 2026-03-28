import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/detail/data/datasource/detail_remote_datasource.dart';
import 'package:imdb_apps/features/detail/data/datasource/image_imdb_remote_datasource.dart';
import 'package:imdb_apps/features/detail/data/repository/detail_repository_impl.dart';
import 'package:imdb_apps/features/detail/domain/entitiy/detail_entitiy.dart';
import 'package:imdb_apps/features/detail/domain/usecase/detail_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'detail_provider.g.dart';

@riverpod
class Detail extends _$Detail {
  @override
  Future<DetailEntitiy?> build() async {
    return await null;
  }

  Future<DetailEntitiy> search(String id) async {
    // create instance of datasource
    final ImageImdbRemoteDatasourceImpl imageImdbRemoteDatasourceImpl =
        ImageImdbRemoteDatasourceImpl();
    final DetailRemoteDatasourceImpl detailRemoteDatasourceImpl =
        DetailRemoteDatasourceImpl(
            dio: Dio(),
            imageImdbRemoteDatasourceImpl: imageImdbRemoteDatasourceImpl);

    // create repository instance
    final DetailRepositoryImpl detailRepositoryImpl = DetailRepositoryImpl(
        detailRemoteDatasourceImpl: detailRemoteDatasourceImpl);

    // create usecase instance
    final DetailUsecase detailUsecase =
        DetailUsecase(detailRepository: detailRepositoryImpl);

    // get data
    Either<Failure, DetailEntitiy> data = await detailUsecase.getDetail(id: id);

    return data.fold((error) {
      throw Exception(["Error when getting data : $error"]);
    }, (data) {
      return data;
    });
  }

  Future<void> searchData({required String id}) async {
    state = AsyncValue.loading();

    try {
      final data = await search(id);

      state = AsyncValue.data(data);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}
