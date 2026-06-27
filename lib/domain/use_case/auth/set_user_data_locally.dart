import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';

class SetUserDataLocally extends NormalUseCase<NoType, UserData?> {
  final AuthRepository _authRepository;

  SetUserDataLocally(this._authRepository);

  @override
  Future<NoType> call(UserData? params) async {
    await _authRepository.setUserDataLocally(params);
    return NoType();
  }
}
