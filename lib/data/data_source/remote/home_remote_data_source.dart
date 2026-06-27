import 'dart:convert';

import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/request.dart';
import 'package:eaqarat/data/model/account_model.dart';
import 'package:eaqarat/data/model/ad_model.dart';
import 'package:eaqarat/data/model/area_details_model.dart';
import 'package:eaqarat/data/model/category_model.dart';
import 'package:eaqarat/data/model/contract_model.dart';
import 'package:eaqarat/data/model/map_ad_details_model.dart';
import 'package:eaqarat/data/model/map_ads_model.dart';
import 'package:eaqarat/data/model/marketer_model.dart';
import 'package:eaqarat/data/model/order_model.dart';
import 'package:eaqarat/data/model/review_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<CategoryModel>> getTypes();

  Future<List<CategoryModel>> getServices();

  Future<List<CategoryModel>> getCities();

  Future<List<CategoryModel>> getAreasByCity(int cityId);

  Future<MapAdsModel> getMapAds({int? area, int? type});

  Future<List<AdModel>> getAdsByArea(int area);

  Future<MapAdDetailsModel> getMapAdBrief(int adId);

  Future<AreaDetailsModel> getAreaDetails(int areaId);

  Future<List<MarketerModel>> getMarketers();

  Future<List<MarketerModel>> getFollowMarketers(String token);

  Future<bool> followMarketer(String token, int id);

  Future<bool> unFollowMarketer(String token, int id);

  Future<ReviewModel> ratingArea(String token, dynamic data);

  Future<List<AdModel>> search(String query);

  Future<AccountModel> getMarketerProfile(int id);

  Future<String> getMyContactWithApp(String token);

  Future<String> geContract(String token, int contractId);

  Future<List<ContractModel>> getOwnersContracts(String token);

  Future<List<OrderModel>> getUserOrders(String token);

  Future<bool> deleteUserOrder(String token, int id);
}

class HomeRemoteDataSourceImp implements HomeRemoteDataSource {
  final Request _request;

  HomeRemoteDataSourceImp(this._request);

  @override
  Future<List<CategoryModel>> getServices() async {
    final result = await _request(path: 'services', method: RequestMethod.GET);

    return (result['data'] as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  @override
  Future<List<CategoryModel>> getTypes() async {
    final result = await _request(path: 'types', method: RequestMethod.GET);

    return (result['data'] as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  @override
  Future<List<AdModel>> getAdsByArea(int area) async {
    final result = await _request(
        path: 'adsByArea?area_id=$area', method: RequestMethod.GET);

    return (result['data'] as List).map((e) => AdModel.fromJson(e)).toList();
  }

  @override
  Future<MapAdsModel> getMapAds({int? area, int? type}) async {
    String query = area != null || type != null ? '?' : '';

    if (area != null) query = query + 'area=$area';
    if (type != null) query = query + 'type=$type';

    final result =
        await _request(path: 'adsOnMap$query', method: RequestMethod.GET);

    return MapAdsModel.fromJson(result);
  }

  @override
  Future<MapAdDetailsModel> getMapAdBrief(int adId) async {
    final result = await _request(
        path: 'adDetails/$adId', method: RequestMethod.GET);
    print(result['data']);
    return MapAdDetailsModel.fromJson(result['data']);
  }

  @override
  Future<AreaDetailsModel> getAreaDetails(int areaId) async {
    final result =
        await _request(path: 'area/$areaId/review', method: RequestMethod.GET);
    return AreaDetailsModel.fromJson(result);
  }

  @override
  Future<List<MarketerModel>> getMarketers() async {
    final result = await _request(path: 'marketers', method: RequestMethod.GET);

    return (result['data'] as List)
        .map((e) => MarketerModel.fromJson(e))
        .toList();
  }

  @override
  Future<List<MarketerModel>> getFollowMarketers(String token) async {
    final result = await _request(
        path: 'myMarketers', method: RequestMethod.GET, token: token);

    return (result['data'] as List)
        .map((e) => MarketerModel.fromJson(e))
        .toList();
  }

  @override
  Future<bool> followMarketer(String token, int id) async {
    final result = await _request(
        path: 'follow?follower_id=$id',
        method: RequestMethod.POST,
        token: token);

    return result['message'] == 'success follow';
  }

  @override
  Future<bool> unFollowMarketer(String token, int id) async {
    final result = await _request(
        path: 'unfollow/$id', method: RequestMethod.POST, token: token);

    return result['message'] == 'success unfollow';
  }

  @override
  Future<ReviewModel> ratingArea(String token, data) async {
    final result = await _request(
        path: 'review', method: RequestMethod.POST, data: data, token: token);

    return ReviewModel.formJson(result['data']);
  }

  @override
  Future<List<AdModel>> search(String query) async {
    final result =
        await _request(path: 'searchAds' + query, method: RequestMethod.GET);

    return (result['data'] as List).map((e) => AdModel.fromJson(e)).toList();
  }

  @override
  Future<List<CategoryModel>> getCities() async {
    final result = await _request(path: 'cities', method: RequestMethod.GET);

    return (result['data'] as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  @override
  Future<List<CategoryModel>> getAreasByCity(int cityId) async {
    final result = await _request(
        path: 'areas?city_id=$cityId', method: RequestMethod.GET);

    return (result['data'] as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  @override
  Future<AccountModel> getMarketerProfile(int id) async {
    final result =
        await _request(path: 'marketed/$id', method: RequestMethod.GET);

    return AccountModel.fromJson(result, isMarketer: true);
  }

  @override
  Future<String> getMyContactWithApp(String token) async {
    final result = await _request(
        path: 'contract', method: RequestMethod.GET, token: token);

    return result['data'];
  }

  @override
  Future<List<ContractModel>> getOwnersContracts(String token) async {
    final result = await _request(
        path: 'listMarketerContract', method: RequestMethod.GET, token: token);

    return (result['data'] as List)
        .map((e) => ContractModel.fromMap(e))
        .toList();
  }

  @override
  Future<String> geContract(String token, int contractId) async {
    final result = await _request(
        path: 'marketerContract/$contractId',
        method: RequestMethod.GET,
        token: token);

    return result['data'];
  }

  @override
  Future<bool> deleteUserOrder(String token, int id) async {
    final result = await _request(
        path: 'requests/$id', method: RequestMethod.DELETE, token: token);

    return result['message'] == 'submitted';
  }

  @override
  Future<List<OrderModel>> getUserOrders(String token) async {
    final result = await _request(
        path: 'requests', method: RequestMethod.GET, token: token);
    return (result['data'] as List).map((e) => OrderModel.fromMap(e)).toList();
  }
}
