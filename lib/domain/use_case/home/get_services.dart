import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/category.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class GetServices extends UseCase<List<Category>, NoParams>{
  final HomeRepository _homeRepository;

  GetServices(this._homeRepository);
  @override
  Future<Either<Failure, List<Category>>> call(NoParams params) {
    return _homeRepository.getServices();
  }
}