import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/current_auctions.dart';
import 'package:eaqarat/domain/repository/auction_repository.dart';

class GetCurrentAuction extends UseCase<CurrentAuction, String> {
  final AuctionRepository auctionRepository;

  GetCurrentAuction(this.auctionRepository);

  @override
  Future<Either<Failure, CurrentAuction>> call(String params) {
    return auctionRepository.getCurrentAuction(params);
  }
}
