import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/detail/data/model/detail_model.dart';
import 'package:imdb_apps/features/detail/domain/repository/detail_repository.dart';

class DetailUsecase {
  // create instance of repository
  final DetailRepository detailRepository;

  const DetailUsecase({required this.detailRepository});

  Future<Either<Failure, DetailModel>> getDetail({required String id}) async {
    return await detailRepository.getDetail(id: id);
  }
}
