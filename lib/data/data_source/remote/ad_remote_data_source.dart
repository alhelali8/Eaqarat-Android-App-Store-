import 'package:dio/dio.dart';
import 'package:eaqarat/Helper/request.dart';
import 'package:eaqarat/data/model/ad_details_model.dart';
import 'package:eaqarat/data/model/ad_model.dart';

abstract class AdRemoteDataSource {
  Future<bool> addAd(FormData formData, String token);

  Future<AdDetailsModel> getAd(int id);

  Future<bool> deleteAdImage(
      {required String token, required int adId, required int imageId});

  Future<bool> editAd(FormData formData, int adId, String token);

  Future<bool> deleteAd(int adId, String token);

  Future<bool> addAdToFavorite(int adId, String token);

  Future<bool> removeAdFromFavorite(int adId, String token);

  Future<List<AdModel>> getFeaturedAds(bool isByPrice);

  Future<List<AdModel>> getBankAds(bool isByPrice);

  Future<List<AdModel>> getFavoriteAds(String token);

  Future<bool> reShareAd(String token, int adId);
}

class AdRemoteDataSourceImp implements AdRemoteDataSource {
  final Request _request;

  AdRemoteDataSourceImp(this._request);

  @override
  Future<bool> addAd(FormData formData, String token) async {
    final result = await _request(
        path: 'addAd',
        method: RequestMethod.POST,
        data: formData,
        token: token);

    return result['message'] == 'submitted';
  }

  @override
  Future<AdDetailsModel> getAd(int id) async {
    final result =
        await _request(path: 'showAd/$id', method: RequestMethod.GET);

    return AdDetailsModel.fromJson(result);
  }

  @override
  Future<bool> deleteAdImage(
      {required String token, required int adId, required int imageId}) async {
    final result = await _request(
        path: 'ad/$adId/deleteImage$imageId',
        method: RequestMethod.DELETE,
        token: token);

    return result['status'] == true;
  }

  @override
  Future<bool> editAd(FormData formData, int adId, String token) async {
    final result = await _request(
        path: 'editAd/$adId',
        method: RequestMethod.POST,
        data: formData,
        token: token);

    return result['message'] == 'Ad has been updated successfully';
  }

  @override
  Future<bool> deleteAd(int adId, String token) async {
    final result = await _request(
        path: 'deleteAd/$adId', method: RequestMethod.DELETE, token: token);

    return result['message'] == ' Ad Deleted ! ';
  }

  @override
  Future<bool> addAdToFavorite(int adId, String token) async {
    final result = await _request(
        path: 'FavouriteAd?ad_id=$adId',
        method: RequestMethod.POST,
        token: token);


    return result['message'] == 'submitted';
  }

  @override
  Future<bool> removeAdFromFavorite(int adId, String token) async {
    final result = await _request(
        path: 'deleteFavouriteAd/$adId',
        method: RequestMethod.DELETE,
        token: token);

    return result['message'] == 'Done';
  }

  @override
  Future<List<AdModel>> getFeaturedAds(bool isByPrice) async {
    final result = await _request(
        path:
            'featuredAds?order=${isByPrice ? 'price' : 'created_at'}&orderType=DESC',
        method: RequestMethod.GET);

    return (result['data'] as List).map((e) => AdModel.fromJson(e)).toList();
  }

  @override
  Future<List<AdModel>> getFavoriteAds(String token) async {
    final result = await _request(
        path: 'favourites', method: RequestMethod.GET, token: token);

    return (result['data'] as List).map((e) => AdModel.fromJson(e)).toList();
  }

  @override
  Future<List<AdModel>> getBankAds(bool isByPrice) async {
    final result = await _request(
        path:
            'bankAds?order=${isByPrice ? 'price' : 'created_at'}&orderType=DESC',
        method: RequestMethod.GET);

    return (result['data'] as List).map((e) => AdModel.fromJson(e)).toList();
  }

  @override
  Future<bool> reShareAd(String token, int adId) async {
    final result =
        await _request(path: 'repostAd/$adId', method: RequestMethod.POST);

    return result['status'] == true;
  }
}
