import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AreaRatingWidget extends StatelessWidget {
  final int percentage;
  final String title;
  final Color color;

  const AreaRatingWidget(
      {Key? key,
      required this.percentage,
      required this.title,
      this.color = Colors.indigo})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      height: 110,
      child: Column(
        children: [
          Stack(
            children: [
              Positioned.fill(
                  child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        '${percentage * 20}%',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                        ),
                      ))),
              SizedBox(
                width: 60,
                height: 55,
                child: TweenAnimationBuilder<double>(
                  tween:
                      Tween<double>(begin: 0.0, end: (percentage * 20) / 100),
                  duration: const Duration(milliseconds: 1000),
                  builder: (context, value, _) => CircularProgressIndicator(
                      backgroundColor: Colors.grey,
                      color: color,
                      strokeWidth: 10,
                      value: value),
                ),
              ),
            ],
          ),
          SizedBox(height: 3,),
          Text(
            title,
            style: Get.textTheme.caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          )
        ],
      ),
    );
  }
}
