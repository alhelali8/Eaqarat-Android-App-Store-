import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/review.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class RatingArea extends UseCase<Review, RatingAreaParams> {
  final HomeRepository _repository;

  RatingArea(this._repository);

  @override
  Future<Either<Failure, Review>> call(RatingAreaParams params) {
    return _repository.ratingArea(params);
  }
}

class RatingAreaParams {
  final String token;
  final int area;
  final String comment;
  final double areaRating;
  final double servicesRating;

  RatingAreaParams(
      {required this.token,
      required this.area,
      required this.comment,
      required this.areaRating,
      required this.servicesRating});

  Map<String, dynamic> toJson() => {
        'area_id': area,
        'rate': areaRating,
        'comment': comment,
        'type': servicesRating,
      };
}
