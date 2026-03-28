import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search/domain/entity/language_list_entity.dart';
import 'package:imdb_apps/features/search/domain/repository/language_repository.dart';

class LanguageUsecase {
  final LanguageRepository languageRepository;

  const LanguageUsecase({required this.languageRepository});

  Future<Either<Failure, LanguageListEntity>> getLanguages() async {
    return await languageRepository.getLanguage();
  }
}
