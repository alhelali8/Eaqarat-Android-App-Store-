import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

SectionSerech(
    {required VoidCallback onRatingClick,
    required VoidCallback onAreaClick,
    required VoidCallback onSearchClick,
    required String currentArea}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            GestureDetector(
              onTap: onSearchClick,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.blue,
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text('البحث'),
                      sizedBoxw5(),
                      SvgPicture.asset('assets/image/menu/search.svg'),
                    ],
                  ),
                ),
              ),
            ),
            sizedBoxw10(),
            InkWell(
              onTap: onAreaClick,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    ' حي $currentArea',
                    style: TextStyle(color: Colors.grey.shade500),
                  ),
                ),
              ),
            ),
            sizedBoxw10(),
            InkWell(
              onTap: onRatingClick,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SvgPicture.asset('assets/image/menu/star.svg'),
                      sizedBoxw5(),
                      Text(
                        'تقيم الحى',
                        style: TextStyle(color: Colors.grey.shade500),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
