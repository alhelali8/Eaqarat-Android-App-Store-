import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/ad.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';

class GetFeaturedAds extends UseCase<List<Ad>, bool> {
  final AdRepository _repository;

  GetFeaturedAds(this._repository);

  @override
  Future<Either<Failure, List<Ad>>> call(bool params) {
    return _repository.getFeaturedAds(params);
  }
}