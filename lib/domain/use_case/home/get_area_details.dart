import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/area_details.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class GetAreaDetails extends UseCase<AreaDetails, int> {
  final HomeRepository _homeRepository;

  GetAreaDetails(this._homeRepository);

  @override
  Future<Either<Failure, AreaDetails>> call(int params) {
    return _homeRepository.getAreaDetails(params);
  }
}