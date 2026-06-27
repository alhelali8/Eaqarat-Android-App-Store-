import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/ad.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class GetAreaAds extends UseCase<List<Ad>, int> {
  final HomeRepository _homeRepository;

  GetAreaAds(this._homeRepository);

  @override
  Future<Either<Failure, List<Ad>>> call(int params) {
    return _homeRepository.getAreaAds(params);
  }
}
