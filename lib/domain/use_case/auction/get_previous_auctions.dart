import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/previous_auction.dart';
import 'package:eaqarat/domain/repository/auction_repository.dart';

class GetPreviousAuctions extends UseCase<List<PreviousAuction>, NoParams> {
  final AuctionRepository auctionRepository;

  GetPreviousAuctions(this.auctionRepository);

  @override
  Future<Either<Failure, List<PreviousAuction>>> call(NoParams params) {
    return auctionRepository.getPreviousAuctions();
  }
}
