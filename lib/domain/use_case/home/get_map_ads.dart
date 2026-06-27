import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/map_ads.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class GetMapAds extends UseCase<MapAds, GetMapAdsParams> {
  final HomeRepository _homeRepository;

  GetMapAds(this._homeRepository);

  @override
  Future<Either<Failure, MapAds>> call(GetMapAdsParams params) {
    return _homeRepository.getMapAds(type: params.type, area: params.area);
  }
}

class GetMapAdsParams {
  final int? area;
  final int? type;

  GetMapAdsParams({this.area, this.type});
}
