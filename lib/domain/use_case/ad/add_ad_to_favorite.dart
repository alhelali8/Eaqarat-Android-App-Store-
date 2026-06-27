import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';

class AddAdToFavorite extends UseCase<bool, AddAdToFavoriteParams> {
  final AdRepository _repository;

  AddAdToFavorite(this._repository);

  @override
  Future<Either<Failure, bool>> call(AddAdToFavoriteParams params) {
    return _repository.addAdToFavorite(params);
  }
}

class AddAdToFavoriteParams {
  final String token;
  final int adId;

  AddAdToFavoriteParams(this.token, this.adId);
}
