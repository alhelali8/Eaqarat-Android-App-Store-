import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/exception.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/data/data_source/remote/ad_remote_data_source.dart';
import 'package:eaqarat/domain/entity/ad.dart';
import 'package:eaqarat/domain/entity/ad_details.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad_to_favorite.dart';
import 'package:eaqarat/domain/use_case/ad/add_service.dart';
import 'package:eaqarat/domain/use_case/ad/delete_ad.dart';
import 'package:eaqarat/domain/use_case/ad/delete_ad_image.dart';
import 'package:eaqarat/domain/use_case/ad/edit_ad.dart';
import 'package:eaqarat/domain/use_case/ad/remove_ad_from_favorite.dart';

class AdRepositoryImp implements AdRepository {
  final AdRemoteDataSource _adRemoteDataSource;

  AdRepositoryImp(this._adRemoteDataSource);

  @override
  Future<Either<Failure, bool>> addAd(AddAdParams addAdParams) async {
    try {
      final result = await _adRemoteDataSource.addAd(
          await addAdParams.toFormData(), addAdParams.token);

      return Right(result);
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, bool>> addService(AddServiceParams addAdParams) async {
    try {
      final result = await _adRemoteDataSource.addAd(
          await addAdParams.toFormData(), addAdParams.token);

      return Right(result);
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, AdDetails>> getAd(int id) async {
    try {
      final result = await _adRemoteDataSource.getAd(id);

      return Right(AdDetails.fromModel(result));
    } catch (e) {

      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, bool>> deleteAdImage(
      DeleteAdImageParams params) async {
    try {
      final result = await _adRemoteDataSource.deleteAdImage(
          token: params.token, adId: params.adId, imageId: params.imageId);

      return Right(result);
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, bool>> editAd(EditAdParams params) async {
    try {
      final result = await _adRemoteDataSource.editAd(
          await params.toFormData(), params.adId, params.token);

      return Right(result);
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, bool>> deleteAd(DeleteAdParams params) async {
    try {
      final result =
          await _adRemoteDataSource.deleteAd(params.adId, params.token);

      return Right(result);
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, List<Ad>>> getFeaturedAds(bool isByPrice) async {
    try {
      final result = await _adRemoteDataSource.getFeaturedAds(isByPrice);
      return Right(result.map((e) => Ad.fromModel(e)).toList());
    } catch (e) {

      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, bool>> addAdToFavorite(
      AddAdToFavoriteParams params) async {
    try {
      final result =
          await _adRemoteDataSource.addAdToFavorite(params.adId, params.token);

      return Right(result);
    } catch (e) {
      print(e);
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, bool>> removeAdFromFavorite(
      RemoveAdFromFavoriteParams params) async {
    try {
      final result = await _adRemoteDataSource.removeAdFromFavorite(
          params.adId, params.token);

      return Right(result);
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, List<Ad>>> getFavoriteAds(String token) async {
    try {
      final result = await _adRemoteDataSource.getFavoriteAds(token);
      return Right(result.map((e) => Ad.fromModel(e)).toList());
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, List<Ad>>> getBankAds(bool isByPrice) async {
    try {
      final result = await _adRemoteDataSource.getBankAds(isByPrice);

      return Right(result.map((e) => Ad.fromModel(e)).toList());
    } catch (e) {
      print(e);
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, bool>> reShareAd(String token, int adId) async {
    try {
      final result = await _adRemoteDataSource.reShareAd(token, adId);
      return Right(result);
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }
}
