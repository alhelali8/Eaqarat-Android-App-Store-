import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/app_info.dart';
import 'package:eaqarat/domain/repository/account_repository.dart';

class GetAppInfo extends UseCase<AppInfo, NoParams> {
  final AccountRepository _repository;

  GetAppInfo(this._repository);

  @override
  Future<Either<Failure, AppInfo>> call(NoParams params) {
    return _repository.getAppInfo();
  }
}
