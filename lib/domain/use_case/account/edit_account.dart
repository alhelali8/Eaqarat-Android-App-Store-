import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/account_repository.dart';
import 'package:uuid/uuid.dart';

class EditAccount extends UseCase<bool, EditAccountParams> {
  final AccountRepository _repository;

  EditAccount(this._repository);

  @override
  Future<Either<Failure, bool>> call(EditAccountParams params) {
    return _repository.editAccount(params);
  }
}

class EditAccountParams {
  final String token;
  final String name;
  final String facilityName;
  final String realEstateAdvertiserNumber;
  final String? image;

  EditAccountParams(
      {required this.token,
      required this.name,
      required this.facilityName,
      required this.realEstateAdvertiserNumber,
      this.image});

  Future<FormData> toFormData() async {
    final data = {
      'name': name,
      'facilityName': facilityName,
      'realEstateAdvertiserNumber': realEstateAdvertiserNumber,
      '_method': 'put'
    };

    return image != null
        ? FormData.fromMap({
            ...data,
            "img": await MultipartFile.fromFile(
              image!,
              filename: Uuid().v1() + '.jpeg',
            ),
          })
        : FormData.fromMap({
            ...data,
          });
  }
}
