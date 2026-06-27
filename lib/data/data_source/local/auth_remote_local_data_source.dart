import 'package:eaqarat/Helper/local_data_service.dart';
import 'package:eaqarat/data/model/user_data_model.dart';

abstract class AuthLocalDataSource {
  Future<void> setUserData(UserDataModel? userDataModel);

  UserDataModel? getUserData();

  bool isLoginSkipped();

  Future<void> setLoginSkipped(bool status);
}

class AuthLocalDataSourceImp implements AuthLocalDataSource {
  final _localDataService = LocalDataService('auth');

  final userDataKey = 'user';
  final skippedLoginKey = 'skipped_login';

  @override
  Future<void> setUserData(UserDataModel? userDataModel) async {
    await _localDataService.save(userDataModel?.toMap(), userDataKey);
  }

  @override
  UserDataModel? getUserData() {
    final result = _localDataService.read(userDataKey);
    return result == null ? null : UserDataModel.fromMap(result);
  }

  @override
  bool isLoginSkipped() {
    final result = _localDataService.read(skippedLoginKey);
    return result == null || result == false ? false : true;
  }

  @override
  Future<void> setLoginSkipped(bool status) async {
    await _localDataService.save(status, skippedLoginKey);
  }
}
