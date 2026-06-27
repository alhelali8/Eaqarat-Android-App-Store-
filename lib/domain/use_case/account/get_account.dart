import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/account.dart';
import 'package:eaqarat/domain/repository/account_repository.dart';

class GetAccount extends UseCase<Account, GetAccountParams> {
  final AccountRepository _accountRepository;

  GetAccount(this._accountRepository);

  @override
  Future<Either<Failure, Account>> call(GetAccountParams params) {
    return _accountRepository.getAccount(params);
  }
}

class GetAccountParams {
  final String token;
  final String? accountId;

  GetAccountParams({required this.token, this.accountId});
}
