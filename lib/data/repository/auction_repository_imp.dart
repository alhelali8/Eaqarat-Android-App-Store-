import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/exception.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/data/data_source/remote/auction_remote_data_source.dart';
import 'package:eaqarat/domain/entity/previous_auction.dart';
import 'package:eaqarat/domain/repository/auction_repository.dart';
import 'package:eaqarat/domain/entity/current_auctions.dart';

class AuctionRepositoryImp extends AuctionRepository {
  final AuctionRemoteDataSource _auctionRemoteDataSource;

  AuctionRepositoryImp(this._auctionRemoteDataSource);

  @override
  Future<Either<Failure, List<PreviousAuction>>> getPreviousAuctions() async {
    try {
      final result = await _auctionRemoteDataSource.getPreviousAuctions();

      return Right(result.map((e) => PreviousAuction.fromModel(e)).toList());
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, CurrentAuction>> getCurrentAuction(
      String token) async {
    try {
      final result = await _auctionRemoteDataSource.getCurrentAuction(token);

      return Right(CurrentAuction.fromModel(result));
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, bool>> addAuctionPrice(
      String token, int auctionId, double value) async {
    try {
      final result = await _auctionRemoteDataSource.addAuctionPrice(
          token, auctionId, value);
      return Right(result);
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }
}
