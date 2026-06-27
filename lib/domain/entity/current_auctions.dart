import 'package:eaqarat/data/model/current_auction_model.dart';

class CurrentAuction extends CurrentAuctionModel {
  CurrentAuction(
      {required int id,
      required int adId,
      required int minPrice,
      required String stateDate,
      required String endDate,
      required String type,
      required int status,
      required List<String> images,
      required List<CurrentAuctionModelDetailsModel> details})
      : super(
            id: id,
            adId: adId,
            minPrice: minPrice,
            stateDate: stateDate,
            endDate: endDate,
            type: type,
            status: status,
            images: images,
            details: details);

  factory CurrentAuction.fromModel(CurrentAuctionModel currentAuctionModel) =>
      CurrentAuction(
          id: currentAuctionModel.id,
          adId: currentAuctionModel.adId,
          status: currentAuctionModel.status,
          details: currentAuctionModel.details,
          endDate: currentAuctionModel.endDate,
          images: currentAuctionModel.images,
          minPrice: currentAuctionModel.minPrice,
          stateDate: currentAuctionModel.stateDate,
          type: currentAuctionModel.type);
}
