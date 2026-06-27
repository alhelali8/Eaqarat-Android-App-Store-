import 'package:eaqarat/data/model/review_model.dart';

class Review extends ReviewModel {
  Review(
      {required int id,
      required double rate,
      required String comment,
      required String user})
      : super(id: id, rate: rate, comment: comment, user: user);

  factory Review.fromModel(ReviewModel reviewModel) => Review(
      id: reviewModel.id,
      rate: reviewModel.rate,
      comment: reviewModel.comment,
      user: reviewModel.user);
}
