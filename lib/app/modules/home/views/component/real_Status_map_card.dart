import 'package:cached_network_image/cached_network_image.dart';
import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/material.dart';

realStatusMapCard(
    {required String imageurl,
    required String realStausName,
    required String realStaustime,
    required String realStausPrice,
    required int realStaustollatCount,
    required int realStausBadCount,
    required String realStausAddress,
    required int realStausRoomsCount,
    required VoidCallback onTap}) {
  return InkWell(
    onTap: () {
      onTap();
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
      child: Container(
        height: 120,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  realStausName,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                sizedBoxH5(),
                Row(
                  children: [
                    Text(
                      realStausPrice,
                      style: TextStyle(fontSize: 15, color: Colors.blue),
                    ),
                    sizedBoxw10(),
                    Text('ريال'),
                  ],
                ),
                sizedBoxH5(),
                Row(
                  children: [
                    Row(
                      children: [
                        Image.asset('assets/image/toallit.png'),
                        sizedBoxw5(),
                        Text(
                          realStaustollatCount.toString(),
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                    sizedBoxw5(),
                    Row(
                      children: [
                        Image.asset('assets/image/set.png'),
                        sizedBoxw5(),
                        Text(
                          realStausRoomsCount.toString(),
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                    sizedBoxw5(),
                    Row(
                      children: [
                        Image.asset('assets/image/slumber.png'),
                        sizedBoxw5(),
                        Text(
                          realStausBadCount.toString(),
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
                sizedBoxH5(),
                Text(realStausAddress),
              ],
            ),
            sizedBoxw10(),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: imageurl,
                height: 200,
                width: 150,
                fit: BoxFit.fill,
                placeholder: (context, url) => SizedBox(
                  height: 200,
                  width: 150,
                ),
                errorWidget: (context, url, error) => SizedBox(
                  height: 200,
                  width: 150,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
