import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/domain/entity/ad.dart';
import 'package:eaqarat/domain/entity/ad_details.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad.dart';
import 'package:eaqarat/domain/use_case/ad/add_ad_to_favorite.dart';
import 'package:eaqarat/domain/use_case/ad/add_service.dart';
import 'package:eaqarat/domain/use_case/ad/delete_ad.dart';
import 'package:eaqarat/domain/use_case/ad/delete_ad_image.dart';
import 'package:eaqarat/domain/use_case/ad/edit_ad.dart';
import 'package:eaqarat/domain/use_case/ad/remove_ad_from_favorite.dart';

abstract class AdRepository {
  Future<Either<Failure, bool>> addAd(AddAdParams addAdParams);

  Future<Either<Failure, bool>> addService(AddServiceParams addAdParams);

  Future<Either<Failure, AdDetails>> getAd(int id);

  Future<Either<Failure, bool>> deleteAdImage(DeleteAdImageParams params);

  Future<Either<Failure, bool>> editAd(EditAdParams params);

  Future<Either<Failure, bool>> deleteAd(DeleteAdParams params);

  Future<Either<Failure, bool>> addAdToFavorite(AddAdToFavoriteParams params);

  Future<Either<Failure, bool>> removeAdFromFavorite(
      RemoveAdFromFavoriteParams params);

  Future<Either<Failure, List<Ad>>> getFavoriteAds(String token);

  Future<Either<Failure, List<Ad>>> getFeaturedAds(bool isByPrice);

  Future<Either<Failure, List<Ad>>> getBankAds(bool isByPrice);

  Future<Either<Failure, bool>> reShareAd(String token, int adId);
}
