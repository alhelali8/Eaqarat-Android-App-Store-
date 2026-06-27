import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';

class DeleteAdImage extends UseCase<bool, DeleteAdImageParams> {
  final AdRepository _repository;

  DeleteAdImage(this._repository);

  @override
  Future<Either<Failure, bool>> call(DeleteAdImageParams params) {
    return _repository.deleteAdImage(params);
  }
}

class DeleteAdImageParams {
  final String token;
  final int adId;
  final int imageId;

  DeleteAdImageParams(
      {required this.token, required this.adId, required this.imageId});
}
