import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/repository/auth_repository.dart';

class Register extends UseCase<bool, RegisterParams> {
  final AuthRepository _authRepository;

  Register(this._authRepository);

  @override
  Future<Either<Failure, bool>> call(RegisterParams params) {
    return _authRepository.register(params);
  }
}

class RegisterParams {
  final String name;
  final String email;
  final String phone;
  final String password;
  final int areaId;
  final String type;
  final int? realEstateAdvertiserNumber;
  final String? facilityName;

  RegisterParams(
      {required this.name,
      required this.email,
      required this.phone,
      required this.password,
      required this.areaId,
      required this.type,
      this.realEstateAdvertiserNumber,
      this.facilityName});

  Map<String, dynamic> toJson() {
    final map = {
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'area_id': areaId,
      'type': type
    };
    if (facilityName != null) {
      map['realEstateAdvertiserNumber'] = realEstateAdvertiserNumber!;
      map['facilityName'] = facilityName!;
    }
    return map;
  }
}
