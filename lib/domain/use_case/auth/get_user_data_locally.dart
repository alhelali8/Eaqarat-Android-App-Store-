import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';

class GetUserDataLocally extends NoFutureUseCase<UserData?, NoParams> {
  final AuthRepository _authRepository;

  GetUserDataLocally(this._authRepository);

  @override
  UserData? call(NoParams params) {
    return _authRepository.getUserDataLocally();
  }
}
