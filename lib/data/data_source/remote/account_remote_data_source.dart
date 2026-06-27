import 'package:eaqarat/Helper/request.dart';
import 'package:eaqarat/data/model/account_model.dart';
import 'package:eaqarat/data/model/app_info_model.dart';

abstract class AccountRemoteDataSource {
  Future<AccountModel> getAccount({required String token, String? accountId});

  Future<AppInfoModel> getAppInfo();

  Future<bool> editAccount(String token, dynamic formData);

  Future<bool> verifyAccount(
      String token, String facilityName, int realEstateAdvertiserNumber);
}

class AccountRemoteDataSourceImp implements AccountRemoteDataSource {
  final Request _request;

  AccountRemoteDataSourceImp(this._request);

  @override
  Future<AccountModel> getAccount(
      {required String token, String? accountId}) async {
    final result = await _request(
        path: 'profile', method: RequestMethod.GET, token: token);

    return AccountModel.fromJson(result);
  }

  @override
  Future<AppInfoModel> getAppInfo() async {
    final result = await _request(path: 'settings', method: RequestMethod.GET);

    return AppInfoModel.fromJson(result);
  }

  @override
  Future<bool> editAccount(String token, formData) async {
    final result = await _request(
        path: 'updateProfile',
        method: RequestMethod.POST,
        data: formData,
        token: token);

    return result['message'] == 'messages.update_profile';
  }

  @override
  Future<bool> verifyAccount(
      String token, String facilityName, int realEstateAdvertiserNumber) async {
    final result = await _request(
        path: 'accountMarketing',
        method: RequestMethod.POST,
        data: {
          'facilityName': facilityName,
          'realEstateAdvertiserNumber': realEstateAdvertiserNumber,
        },
        token: token);
    return result['status'] == true;
  }
}
