import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';

class SetLoginSkipped extends NormalUseCase<NoType, bool> {
  final AuthRepository _authRepository;

  SetLoginSkipped(this._authRepository);

  @override
  Future<NoType> call(bool params) async {
    await _authRepository.setLoginSkipped(params);
    return NoType();
  }
}
