import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/ad.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';

class GetFavoriteAds extends UseCase<List<Ad>, String> {
  final AdRepository _repository;

  GetFavoriteAds(this._repository);

  @override
  Future<Either<Failure, List<Ad>>> call(String params) {
    return _repository.getFavoriteAds(params);
  }
}