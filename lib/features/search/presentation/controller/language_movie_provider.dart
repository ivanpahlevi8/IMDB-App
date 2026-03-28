import 'package:dio/dio.dart';
import 'package:imdb_apps/features/search/data/datasource/language_remote_datasource.dart';
import 'package:imdb_apps/features/search/data/repository/language_repository_impl.dart';
import 'package:imdb_apps/features/search/domain/entity/language_list_entity.dart';
import 'package:imdb_apps/features/search/domain/usecase/language_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'language_movie_provider.g.dart';

@riverpod
class LanguageMovie extends _$LanguageMovie {
  @override
  Future<LanguageListEntity> build() async {
    return await search();
  }

  Future<LanguageListEntity> search() async {
    // create instance for datasource
    LanguageRemoteDatasourceImpl languageRemoteDatasourceImpl =
        LanguageRemoteDatasourceImpl(dio: Dio());

    // create instance for repository
    LanguageRepositoryImpl languageRepositoryImpl = LanguageRepositoryImpl(
        languageRemoteDatasourceImpl: languageRemoteDatasourceImpl);

    // create instance of usecase
    LanguageUsecase languageUsecase =
        LanguageUsecase(languageRepository: languageRepositoryImpl);

    // get data
    final data = await languageUsecase.getLanguages();

    return data.fold((error) {
      return LanguageListEntity(allLanguage: []);
    }, (data) {
      return data;
    });
  }
}
