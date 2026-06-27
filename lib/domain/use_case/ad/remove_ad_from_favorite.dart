import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';

class RemoveAdFromFavorite extends UseCase<bool, RemoveAdFromFavoriteParams> {
  final AdRepository _repository;

  RemoveAdFromFavorite(this._repository);

  @override
  Future<Either<Failure, bool>> call(RemoveAdFromFavoriteParams params) {
    return _repository.removeAdFromFavorite(params);
  }
}

class RemoveAdFromFavoriteParams {
  final String token;
  final int adId;

  RemoveAdFromFavoriteParams(this.token, this.adId);
}
