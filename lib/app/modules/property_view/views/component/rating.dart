import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

Rating({
  required double rating,
}) {
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'تقييم الحي',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          RatingBarIndicator(
            rating: rating,
            itemBuilder: (context, index) => Icon(
              Icons.star,
              color: Colors.amber,
            ),
            itemCount: 5,
            itemSize: 20.0,
            direction: Axis.horizontal,
          ),
        ],
      ),
      sizedBoxH15(),
      TextFormField(
        maxLines: 5,
        minLines: 5,
        decoration: InputDecoration(
          hintText: 'اكتب تقييمك',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      )
    ],
  );
}
