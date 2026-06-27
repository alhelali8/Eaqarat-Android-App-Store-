import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/domain/entity/current_auctions.dart';
import 'package:eaqarat/domain/entity/previous_auction.dart';

abstract class AuctionRepository {
  Future<Either<Failure, List<PreviousAuction>>> getPreviousAuctions();

  Future<Either<Failure, CurrentAuction>> getCurrentAuction(String token);

  Future<Either<Failure, bool>> addAuctionPrice(String token, int auctionId, double value);
}
