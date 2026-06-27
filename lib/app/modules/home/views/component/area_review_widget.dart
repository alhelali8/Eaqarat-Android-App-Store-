import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/app/modules/home/views/component/review_widget.dart';
import 'package:eaqarat/app/modules/home/views/component/area_rating_widget.dart';
import 'package:eaqarat/domain/entity/area_details.dart';
import 'package:flutter/material.dart';

class AreaReviewWidget extends StatelessWidget {
  final AreaDetails _areaDetails;
  final VoidCallback? OnRateClick;

  const AreaReviewWidget(this._areaDetails, {Key? key, this.OnRateClick})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            AreaRatingWidget(
              title: 'المياه',
              percentage: _areaDetails.avgWater,
            ),
            AreaRatingWidget(
              title: 'الانترنت',
              percentage: _areaDetails.avgInternet,
              color: Colors.orange,
            ),
            AreaRatingWidget(
              title: 'الشوارع والمرافق',
              percentage: _areaDetails.avgStreet,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            AreaRatingWidget(
              title: 'الخدمات الطبية',
              percentage: _areaDetails.avgMedical,
            ),
            AreaRatingWidget(
              title: 'الخدمات التعليمية',
              percentage: _areaDetails.avgEducation,
              color: Colors.orange,
            ),
          ],
        ),
        Divider(),
        if (OnRateClick != null)
          TextButton(onPressed: OnRateClick, child: Text('قيم الحي')),
        sizedBoxH10(),
        Text('آراء سكان الحي'),
        sizedBoxH10(),
        ..._areaDetails.reviews.map((e) => ReviewWidget(e))
      ],
    );
  }
}
