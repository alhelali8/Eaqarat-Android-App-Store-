import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/ad_details.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';

class GetAdDetails extends UseCase<AdDetails, int> {
  final AdRepository _adRepository;

  GetAdDetails(this._adRepository);

  @override
  Future<Either<Failure, AdDetails>> call(int params) {
    return _adRepository.getAd(params);
  }
}
