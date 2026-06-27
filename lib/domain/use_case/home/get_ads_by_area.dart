import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/ad.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class GetAdsByArea extends UseCase<List<Ad>, GetAdsByAreaParams> {
  final HomeRepository _homeRepository;

  GetAdsByArea(this._homeRepository);

  @override
  Future<Either<Failure, List<Ad>>> call(GetAdsByAreaParams params) {
    return _homeRepository.getAdsByArea(params);
  }
}

class GetAdsByAreaParams {
  final String token;
  final int areaId;

  GetAdsByAreaParams({required this.token, required this.areaId});
}
