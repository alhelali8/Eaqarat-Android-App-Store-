import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/area.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';

class GetAreas extends UseCase<List<Area>, NoParams> {
  final AuthRepository _authRepository;

  GetAreas(this._authRepository);

  @override
  Future<Either<Failure, List<Area>>> call(NoParams params) {
    return _authRepository.getAreas();
  }
}
