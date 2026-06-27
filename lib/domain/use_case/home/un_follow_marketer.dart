import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';
import 'follow_marketer.dart';

class UnFollowMarketer extends UseCase<bool, FollowMarketerParams> {
  final HomeRepository _repository;

  UnFollowMarketer(this._repository);

  @override
  Future<Either<Failure, bool>> call(FollowMarketerParams params) {
    return _repository.unFollowMarketer(params.token, params.id);
  }
}
