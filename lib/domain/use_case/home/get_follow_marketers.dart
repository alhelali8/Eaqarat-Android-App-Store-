import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/marketer.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class GetFollowMarketers extends UseCase<List<Marketer>, String> {
  final HomeRepository _repository;

  GetFollowMarketers(this._repository);

  @override
  Future<Either<Failure, List<Marketer>>> call(String params) {
    return _repository.getFollowMarketers(params);
  }
}
