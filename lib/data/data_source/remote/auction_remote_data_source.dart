import 'package:eaqarat/Helper/request.dart';
import 'package:eaqarat/data/model/current_auction_model.dart';
import 'package:eaqarat/data/model/previous_auction_model.dart';

abstract class AuctionRemoteDataSource {
  Future<List<PreviousAuctionModel>> getPreviousAuctions();

  Future<CurrentAuctionModel> getCurrentAuction(String token);

  Future<bool> addAuctionPrice(String token, int auctionId, double value);
}

class AuctionRemoteDataSourceImp extends AuctionRemoteDataSource {
  final Request _request;

  AuctionRemoteDataSourceImp(this._request);

  @override
  Future<List<PreviousAuctionModel>> getPreviousAuctions() async {
    final result =
        await _request(path: 'previousAuctions', method: RequestMethod.GET);
    return (result['ad'] as List)
        .map((e) => PreviousAuctionModel.fromMap(e))
        .toList();
  }

  @override
  Future<CurrentAuctionModel> getCurrentAuction(String token) async {
    final result = await _request(
        path: 'currentAuction', method: RequestMethod.GET, token: token);
    return CurrentAuctionModel.fromMap(result['data']);
  }

  @override
  Future<bool> addAuctionPrice(
      String token, int auctionId, double value) async {
    final result = await _request(
        path: 'addPrice/$auctionId',
        method: RequestMethod.POST,
        token: token,
        data: {'price': value});
    return result['status'] == true;
  }
}
