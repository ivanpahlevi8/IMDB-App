import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search/domain/entity/language_list_entity.dart';

abstract class LanguageRepository {
  Future<Either<Failure, LanguageListEntity>> getLanguage();
}
