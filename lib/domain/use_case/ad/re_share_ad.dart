import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';

class ReShareAd extends UseCase<bool, ReShareAdParams> {
  final AdRepository _repository;

  ReShareAd(this._repository);

  @override
  Future<Either<Failure, bool>> call(ReShareAdParams params) {
    return _repository.reShareAd(params.token, params.adId);
  }
}

class ReShareAdParams {
  final String token;
  final int adId;

  ReShareAdParams(this.token, this.adId);
}
