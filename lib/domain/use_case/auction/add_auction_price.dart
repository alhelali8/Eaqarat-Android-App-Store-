import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/auction_repository.dart';

class AddAuctionPrice extends UseCase<bool, AddAuctionPriceParams> {
  final AuctionRepository auctionRepository;

  AddAuctionPrice(this.auctionRepository);

  @override
  Future<Either<Failure, bool>> call(AddAuctionPriceParams params) {
    return auctionRepository.addAuctionPrice(
        params.token, params.auctionId, params.value);
  }
}

class AddAuctionPriceParams {
  final String token;
  final int auctionId;
  final double value;

  const AddAuctionPriceParams({
    required this.token,
    required this.auctionId,
    required this.value,
  });
}
