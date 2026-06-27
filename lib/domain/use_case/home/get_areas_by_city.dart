import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/category.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class GetAreasByCity extends UseCase<List<Category>, int>{
  final HomeRepository _homeRepository;

  GetAreasByCity(this._homeRepository);
  @override
  Future<Either<Failure, List<Category>>> call(int params) {
    return _homeRepository.getAreasByCity(params);
  }
}