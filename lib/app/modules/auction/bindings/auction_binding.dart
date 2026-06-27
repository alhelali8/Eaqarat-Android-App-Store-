import 'package:eaqarat/app/modules/%20auction/controllers/auction_controller.dart';
import 'package:eaqarat/data/data_source/remote/auction_remote_data_source.dart';
import 'package:eaqarat/data/repository/auction_repository_imp.dart';
import 'package:eaqarat/domain/repository/auction_repository.dart';
import 'package:eaqarat/domain/use_case/auction/add_auction_price.dart';
import 'package:eaqarat/domain/use_case/auction/get_current_auction.dart';
import 'package:eaqarat/domain/use_case/auction/get_previous_auctions.dart';
import 'package:get/get.dart';

class AuctionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuctionRemoteDataSource>(
        () => AuctionRemoteDataSourceImp(Get.find()));

    Get.lazyPut<AuctionRepository>(() => AuctionRepositoryImp(Get.find()));

    Get.lazyPut(() => GetPreviousAuctions(Get.find()));

    Get.lazyPut(() => GetCurrentAuction(Get.find()));

    Get.lazyPut(() => AddAuctionPrice(Get.find()));

    Get.lazyPut(() => AuctionController());
  }
}
