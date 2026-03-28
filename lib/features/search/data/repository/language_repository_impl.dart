import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search/data/datasource/language_remote_datasource.dart';
import 'package:imdb_apps/features/search/domain/entity/language_list_entity.dart';
import 'package:imdb_apps/features/search/domain/repository/language_repository.dart';

class LanguageRepositoryImpl implements LanguageRepository {
  // create instance of datasource
  final LanguageRemoteDatasourceImpl languageRemoteDatasourceImpl;

  const LanguageRepositoryImpl({required this.languageRemoteDatasourceImpl});

  @override
  Future<Either<Failure, LanguageListEntity>> getLanguage() async {
    try {
      final data = await languageRemoteDatasourceImpl.getLanguages();

      return Right(data);
    } on ServerException {
      return Left(
          ServerFailure(errorMessage: "Error when getting all langauge"));
    }
  }
}
