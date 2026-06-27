import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/data/model/review_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class ReviewWidget extends StatelessWidget {
  final ReviewModel _reviewModel;

  const ReviewWidget(this._reviewModel, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        color: Colors.grey[200],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 30,
                child: Row(
                  children: [
                    RatingBarIndicator(
                      rating: _reviewModel.rate,
                      itemBuilder: (context, index) => Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),
                      itemCount: 5,
                      itemSize: 25.0,
                      direction: Axis.horizontal,
                    ),
                    /*Text(
                      '19 jul 2021',
                      style: TextStyle(
                        fontSize: 12,
                      ),
                    ),*/
                    Divider()
                  ],
                ),
              ),
            ),
            sizedBoxH10(),
            Text(
              _reviewModel.comment,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            sizedBoxH10(),
          ],
        ),
      ),
    );
  }
}
