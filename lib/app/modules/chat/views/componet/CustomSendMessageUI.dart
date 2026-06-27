import 'package:eaqarat/app/modules/chat/views/componet/CustomBubbleShape.dart';
import 'package:flutter/material.dart';

class CustomSendMessageUI extends StatelessWidget {
  final String sendMsgTxt;
  const CustomSendMessageUI({
    Key? key,
    required this.sendMsgTxt,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final sendMsgTxtGroup = Flexible(
        child: Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(
          child: Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.deepOrangeAccent,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                bottomLeft: Radius.circular(18),
                bottomRight: Radius.circular(18),
              ),
            ),
            child: Text(
              sendMsgTxt,
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ),
        CustomPaint(painter: CustomBubbleShape(Colors.deepOrangeAccent)),
      ],
    ));

    return Padding(
      padding: EdgeInsets.only(right: 15, left: 45, top: 15, bottom: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          SizedBox(height: 30),
          sendMsgTxtGroup,
        ],
      ),
    );
  }
}
