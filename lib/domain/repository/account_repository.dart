import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/domain/entity/account.dart';
import 'package:eaqarat/domain/entity/app_info.dart';
import 'package:eaqarat/domain/use_case/account/edit_account.dart';
import 'package:eaqarat/domain/use_case/account/get_account.dart';

abstract class AccountRepository {
  Future<Either<Failure, Account>> getAccount(GetAccountParams params);

  Future<Either<Failure, bool>> editAccount(EditAccountParams params);

  Future<Either<Failure, AppInfo>> getAppInfo();

  Future<Either<Failure, bool>> verifyAccount(
      String token, String facilityName, int realEstateAdvertiserNumber);
}
