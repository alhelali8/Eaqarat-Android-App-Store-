import 'package:eaqarat/app/modules/chat/views/componet/CustomBubbleShape.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class CustomReceivedMessageUI extends StatelessWidget {
  final String receivedMsgTxt;
  const CustomReceivedMessageUI({
    Key? key,
    required this.receivedMsgTxt,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final receivedMsgTxtGroup = Flexible(
        child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Transform(
          alignment: Alignment.center,
          transform: Matrix4.rotationY(math.pi),
          child: CustomPaint(
            painter: CustomBubbleShape(Colors.grey),
          ),
        ),
        Flexible(
          child: Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(18),
                bottomLeft: Radius.circular(18),
                bottomRight: Radius.circular(18),
              ),
            ),
            child: Text(
              receivedMsgTxt,
              style: TextStyle(color: Colors.black, fontSize: 16),
            ),
          ),
        ),
      ],
    ));

    return Padding(
      padding: EdgeInsets.only(right: 45, left: 15, top: 10, bottom: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          SizedBox(height: 30),
          receivedMsgTxtGroup,
        ],
      ),
    );
  }
}
