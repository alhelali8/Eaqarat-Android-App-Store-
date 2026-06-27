import 'package:eaqarat/Helper/request.dart';
import 'package:eaqarat/data/model/area_model.dart';
import 'package:eaqarat/data/model/user_data_model.dart';

abstract class AuthRemoteDataSource {
  Future<bool> register(Map<String, dynamic> data);

  Future<UserDataModel> login(Map<String, dynamic> data);

  Future<UserDataModel> phoneVerification(Map<String, dynamic> data);

  Future<List<AreaModel>> getAreas();

  Future<bool> reSendVerificationCode(String phoneNumber);

  Future<bool> resetPassword(String phoneNumber, String newPassword);
}

class AuthRemoteDataSourceImp implements AuthRemoteDataSource {
  final Request _request;

  AuthRemoteDataSourceImp(this._request);

  @override
  Future<bool> register(Map<String, dynamic> data) async {

    final result = await _request(
        path: 'register', method: RequestMethod.POST, data: data);

    return result['message'] == 'messages.register';
  }

  @override
  Future<UserDataModel> login(Map<String, dynamic> data) async {
    final result =
        await _request(path: 'login', method: RequestMethod.POST, data: data);

    return UserDataModel.fromJson(result);
  }

  @override
  Future<UserDataModel> phoneVerification(Map<String, dynamic> data) async {
    final result = await _request(
        path: 'verification', method: RequestMethod.POST, data: data);
    return UserDataModel.fromJson(result);
  }

  @override
  Future<bool> reSendVerificationCode(String phoneNumber) async {
    final result = await _request(
        path: 'resend',
        method: RequestMethod.POST,
        data: {'phone': phoneNumber});

    return result['status'];
  }

  @override
  Future<List<AreaModel>> getAreas() async {
    final result = await _request(
      path: 'cities',
      method: RequestMethod.GET,
    );
    return (result['data'] as List).map((e) => AreaModel.fromJson(e)).toList();
  }

  @override
  Future<bool> resetPassword(String phoneNumber, String newPassword) async {
    final result = await _request(
        path: 'forgetPassword',
        method: RequestMethod.POST,
        data: {'phone': phoneNumber, 'password': newPassword});

    return result['message'] == 'messages.password_changed';
  }
}
