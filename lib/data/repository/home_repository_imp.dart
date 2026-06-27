import 'package:dartz/dartz.dart' as z;
import 'package:eaqarat/Helper/exception.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/data/data_source/remote/home_remote_data_source.dart';
import 'package:eaqarat/domain/entity/account.dart';
import 'package:eaqarat/domain/entity/ad.dart';
import 'package:eaqarat/domain/entity/area_details.dart';
import 'package:eaqarat/domain/entity/category.dart';
import 'package:eaqarat/domain/entity/contract.dart';
import 'package:eaqarat/domain/entity/map_ad_brief.dart';
import 'package:eaqarat/domain/entity/map_ads.dart';
import 'package:eaqarat/domain/entity/marketer.dart';
import 'package:eaqarat/domain/entity/order.dart';
import 'package:eaqarat/domain/entity/review.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';
import 'package:eaqarat/domain/use_case/home/get_ads_by_area.dart';
import 'package:eaqarat/domain/use_case/home/get_map_ad_brief.dart';
import 'package:eaqarat/domain/use_case/home/rating_area.dart';
import 'package:eaqarat/domain/use_case/home/search.dart';
import 'package:flutter/cupertino.dart';

class HomeRepositoryImp implements HomeRepository {
  final HomeRemoteDataSource _homeRemoteDataSource;

  HomeRepositoryImp(this._homeRemoteDataSource);

  @override
  Future<z.Either<Failure, List<Category>>> getServices() async {
    try {
      final result = await _homeRemoteDataSource.getServices();
      return z.Right(result.map((e) => Category.fromModel(e)).toList());
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, List<Category>>> getTypes() async {
    try {
      final result = await _homeRemoteDataSource.getTypes();

      return z.Right(result.map((e) => Category.fromModel(e)).toList());
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, List<Ad>>> getAdsByArea(
      GetAdsByAreaParams params) async {
    try {
      final result = await _homeRemoteDataSource.getAdsByArea(params.areaId);

      return z.Right(result.map((e) => Ad.fromModel(e)).toList());
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, MapAds>> getMapAds({int? area, int? type}) async {
    try {
      final result =
          await _homeRemoteDataSource.getMapAds(area: area, type: type);

      print(result.items.length);
      return z.Right(MapAds.fromModel(result));
    } catch (e) {
      debugPrint(e.toString());
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, MapAdBrief>> getMapAdBrief(int adId) async {
    try {
      final result = await _homeRemoteDataSource.getMapAdBrief(adId);

      return z.Right(MapAdBrief.fromModel(result));
    } catch (e) {
      print(e);
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, AreaDetails>> getAreaDetails(int area) async {
    try {
      final result = await _homeRemoteDataSource.getAreaDetails(area);

      return z.Right(AreaDetails.fromModel(result));
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, List<Marketer>>> getMarketers() async {
    try {
      final result = await _homeRemoteDataSource.getMarketers();

      return z.Right(result.map((e) => Marketer.fromModel(e)).toList());
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, List<Marketer>>> getFollowMarketers(
      String token) async {
    try {
      final result = await _homeRemoteDataSource.getFollowMarketers(token);

      return z.Right(result.map((e) => Marketer.fromModel(e)).toList());
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, bool>> followMarketer(String token, int id) async {
    try {
      final result = await _homeRemoteDataSource.followMarketer(token, id);

      return z.Right(result);
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, bool>> unFollowMarketer(String token, int id) async {
    try {
      final result = await _homeRemoteDataSource.unFollowMarketer(token, id);

      return z.Right(result);
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, Review>> ratingArea(RatingAreaParams params) async {
    try {
      final result =
          await _homeRemoteDataSource.ratingArea(params.token, params.toJson());

      return z.Right(Review.fromModel(result));
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, List<Ad>>> search(SearchParams searchParams) async {
    try {
      final result = await _homeRemoteDataSource.search(searchParams.toQuery());
      return z.Right(result.map((e) => Ad.fromModel(e)).toList());
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, List<Category>>> getAreasByCity(int cityId) async {
    try {
      final result = await _homeRemoteDataSource.getAreasByCity(cityId);

      return z.Right(result.map((e) => Category.fromModel(e)).toList());
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, List<Category>>> getCities() async {
    try {
      final result = await _homeRemoteDataSource.getCities();

      return z.Right(result.map((e) => Category.fromModel(e)).toList());
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, List<Ad>>> getAreaAds(int areaId) async {
    try {
      final result = await _homeRemoteDataSource.getAdsByArea(areaId);

      return z.Right(result.map((e) => Ad.fromModel(e)).toList());
    } catch (e) {
      print(e);
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, Account>> getMarketerProfile(int id) async {
    try {
      final result = await _homeRemoteDataSource.getMarketerProfile(id);

      return z.Right(Account.fromModel(result));
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, String>> getMyContactWithApp(String token) async {
    try {
      final result = await _homeRemoteDataSource.getMyContactWithApp(token);

      return z.Right(result);
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, List<Contract>>> getOwnersContacts(
      String token) async {
    try {
      final result = await _homeRemoteDataSource.getOwnersContracts(token);

      return z.Right(result.map((e) => Contract.fromModel(e)).toList());
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, String>> getContract(
      String token, int contractId) async {
    try {
      final result = await _homeRemoteDataSource.geContract(token, contractId);

      return z.Right(result);
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, bool>> deleteUserOrder(String token, int id) async {
    try {
      final result = await _homeRemoteDataSource.deleteUserOrder(token, id);

      return z.Right(result);
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }

  @override
  Future<z.Either<Failure, List<Order>>> getUserOrders(String token) async {
    try {
      final result = await _homeRemoteDataSource.getUserOrders(token);

      return z.Right(result.map((e) => Order.fromModel(e)).toList());
    } catch (e) {
      if (e is CustomException) {
        return z.Left(CustomFailure(e.message));
      } else {
        return z.Left(UnknownFailure());
      }
    }
  }
}
