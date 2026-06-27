import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/marketer.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class GetMarketers extends UseCase<List<Marketer>, NoParams> {
  final HomeRepository _homeRepository;

  GetMarketers(this._homeRepository);

  @override
  Future<Either<Failure, List<Marketer>>> call(NoParams params) {
    return _homeRepository.getMarketers();
  }
}
