import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class FollowMarketer extends UseCase<bool, FollowMarketerParams> {
  final HomeRepository _repository;

  FollowMarketer(this._repository);

  @override
  Future<Either<Failure, bool>> call(FollowMarketerParams params) {
    return _repository.followMarketer(params.token, params.id);
  }
}

class FollowMarketerParams {
  final String token;
  final int id;

  FollowMarketerParams(this.token, this.id);
}
