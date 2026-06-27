import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

neighborhoodRating() {
  return Get.defaultDialog(
    title: '',
    titlePadding: EdgeInsets.all(0),
    content: Container(
      width: Get.size.width,
      height: Get.height * .5,
      child: ListView(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                // width: MediaQuery.of(Get.context).size.width,

                color: Colors.blue,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  child: Text(
                    'تقييم حي الرحمانية',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          sizedBoxH10(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              CircularPercentIndicator(
                radius: 40.0,
                lineWidth: 5.0,
                percent: 1.0,
                center: new Text("100%"),
                progressColor: Colors.green,
                footer: Text('data'),
              ),
              CircularPercentIndicator(
                radius: 40.0,
                lineWidth: 5.0,
                percent: 1.0,
                center: new Text("100%"),
                progressColor: Colors.green,
                footer: Text('data'),
              ),
              CircularPercentIndicator(
                radius: 40.0,
                lineWidth: 5.0,
                percent: 1.0,
                center: new Text("100%"),
                progressColor: Colors.green,
                footer: Text('data'),
              ),
            ],
          ),
          sizedBoxH10(),
          Text('آراء سكان الحي'),
          sizedBoxH10(),
          Container(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(
                  3,
                  (index) {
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
                                      rating: 2.75,
                                      itemBuilder: (context, index) => Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                      ),
                                      itemCount: 5,
                                      itemSize: 25.0,
                                      direction: Axis.horizontal,
                                    ),
                                    Text(
                                      '19 jul 2021',
                                      style: TextStyle(
                                        fontSize: 12,
                                      ),
                                    ),
                                    Divider()
                                  ],
                                ),
                              ),
                            ),
                            sizedBoxH10(),
                            Text('نصفه معطل'),
                            sizedBoxH10(),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          sizedBoxH10(),
        ],
      ),
    ),
  );
}
