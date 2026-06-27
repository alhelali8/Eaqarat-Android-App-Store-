import 'package:eaqarat/data/model/previous_auction_model.dart';

class PreviousAuction extends PreviousAuctionModel {
  PreviousAuction(
      {required int id,
      required int adId,
      required int minPrice,
      required String stateDate,
      required String endDate,
      required String type,
      required List<String> images,
      required String userName,
      required int userPrice})
      : super(
            id: id,
            adId: adId,
            minPrice: minPrice,
            stateDate: stateDate,
            endDate: endDate,
            type: type,
            images: images,
            userName: userName,
            userPrice: userPrice);

  factory PreviousAuction.fromModel(
          PreviousAuctionModel previousAuctionModel) =>
      PreviousAuction(
          id: previousAuctionModel.id,
          adId: previousAuctionModel.adId,
          minPrice: previousAuctionModel.minPrice,
          stateDate: previousAuctionModel.stateDate,
          endDate: previousAuctionModel.endDate,
          type: previousAuctionModel.type,
          images: previousAuctionModel.images,
          userName: previousAuctionModel.userName,
          userPrice: previousAuctionModel.userPrice);
}
