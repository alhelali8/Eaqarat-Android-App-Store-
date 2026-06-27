import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/app/modules/owners_contracts/view/contract_view.dart';
import 'package:eaqarat/domain/entity/contract.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/home/get_contract.dart';
import 'package:eaqarat/domain/use_case/home/get_my_contract_with_app.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OwnersContractsController extends GetxController {
  final _getOwnersContracts = Get.find<GetOwnersContracts>();
  final _getContract = Get.find<GetContract>();
  final _getUserData = Get.find<GetUserDataLocally>();

  final _isLoading = Rx(true);
  final _contracts = RxList<Contract>();

  bool get isLoading => _isLoading.value;

  List<Contract> get contracts => _contracts;

  UserData? _userData;

  @override
  void onInit() {
    super.onInit();
    _userData = _getUserData(NoParams());
    getOwnersContracts();
  }

  void getOwnersContracts() async {
    if (_userData != null) {
      if (!isLoading) _isLoading.value = true;
      (await _getOwnersContracts(_userData!.token))
          .fold(_handleFailure, _contracts);
    }
    if (isLoading) _isLoading.value = false;
  }

  void getContractAndNavToView(int contractId) async {
    if (_userData != null) {
      (await _getContract(GetContractParams(_userData!.token, contractId)))
          .fold(_handleFailure, (v) {
        Get.to(ContractView(url: v));
      });
    }
  }

  void _handleFailure(Failure failure) {
    if (_isLoading.value) _isLoading.value = false;


    Get.snackbar(
      'خطأ',
      failure is CustomFailure ? failure.message : 'خطأ غير معروف',
      backgroundColor: Colors.red,
      colorText: Colors.white,
      duration: Duration(seconds: 30),
      snackPosition: SnackPosition.TOP,
    );
  }
}
