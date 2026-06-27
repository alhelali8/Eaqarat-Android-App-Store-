import 'package:dartz/dartz.dart' as z;
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/domain/entity/account.dart';
import 'package:eaqarat/domain/entity/ad.dart';
import 'package:eaqarat/domain/entity/area_details.dart';
import 'package:eaqarat/domain/entity/category.dart';
import 'package:eaqarat/domain/entity/contract.dart';
import 'package:eaqarat/domain/entity/map_ad_brief.dart';
import 'package:eaqarat/domain/entity/map_ads.dart';
import 'package:eaqarat/domain/entity/marketer.dart';
import 'package:eaqarat/domain/entity/review.dart';
import 'package:eaqarat/domain/use_case/home/get_ads_by_area.dart';
import 'package:eaqarat/domain/use_case/home/rating_area.dart';
import 'package:eaqarat/domain/use_case/home/search.dart';
import 'package:eaqarat/domain/entity/order.dart';

abstract class HomeRepository {
  Future<z.Either<Failure, List<Category>>> getTypes();

  Future<z.Either<Failure, List<Category>>> getServices();

  Future<z.Either<Failure, List<Category>>> getCities();

  Future<z.Either<Failure, List<Category>>> getAreasByCity(int cityId);

  Future<z.Either<Failure, List<Ad>>> getAdsByArea(GetAdsByAreaParams params);

  Future<z.Either<Failure, MapAds>> getMapAds({int? area, int? type});

  Future<z.Either<Failure, MapAdBrief>> getMapAdBrief(int adId);

  Future<z.Either<Failure, AreaDetails>> getAreaDetails(int area);

  Future<z.Either<Failure, List<Marketer>>> getMarketers();

  Future<z.Either<Failure, List<Marketer>>> getFollowMarketers(String token);

  Future<z.Either<Failure, bool>> followMarketer(String token, int id);

  Future<z.Either<Failure, bool>> unFollowMarketer(String token, int id);

  Future<z.Either<Failure, Review>> ratingArea(RatingAreaParams params);

  Future<z.Either<Failure, List<Ad>>> search(SearchParams searchParams);

  Future<z.Either<Failure, List<Ad>>> getAreaAds(int areaId);

  Future<z.Either<Failure, Account>> getMarketerProfile(int id);

  Future<z.Either<Failure, String>> getMyContactWithApp(String token);

  Future<z.Either<Failure, List<Contract>>> getOwnersContacts(String token);

  Future<z.Either<Failure, String>> getContract(String token, int contractId);

  Future<z.Either<Failure, List<Order>>> getUserOrders(String token);

  Future<z.Either<Failure, bool>> deleteUserOrder(String token, int id);
}
