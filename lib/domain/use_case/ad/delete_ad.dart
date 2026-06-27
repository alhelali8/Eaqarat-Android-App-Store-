import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';

class DeleteAd extends UseCase<bool, DeleteAdParams> {
  final AdRepository _repository;

  DeleteAd(this._repository);

  @override
  Future<Either<Failure, bool>> call(params) {
    return _repository.deleteAd(params);
  }
}

class DeleteAdParams {
  final String token;
  final int adId;


  DeleteAdParams(this.token, this.adId);
}
