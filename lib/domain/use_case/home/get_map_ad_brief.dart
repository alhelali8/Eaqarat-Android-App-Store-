import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/map_ad_brief.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class GetMapAdBrief extends UseCase<MapAdBrief, int> {
  final HomeRepository _homeRepository;

  GetMapAdBrief(this._homeRepository);

  @override
  Future<Either<Failure, MapAdBrief>> call(int params) {
    return _homeRepository.getMapAdBrief(params);
  }
}