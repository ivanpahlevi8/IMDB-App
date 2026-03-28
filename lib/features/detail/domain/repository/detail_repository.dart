import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/detail/data/model/detail_model.dart';

abstract class DetailRepository {
  Future<Either<Failure, DetailModel>> getDetail({
    required String id,
  });
}
