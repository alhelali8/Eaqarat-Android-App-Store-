import 'package:eaqarat/Helper/bubble_painter.dart';
import 'package:eaqarat/data/model/chat_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MessageWidget extends StatelessWidget {
  final ChatModel chatModel;
  final bool isMe;

  const MessageWidget({required this.chatModel, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Padding(
          padding: EdgeInsets.only(left: 10, right: 10, top: 5),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: 30,
              minWidth: 100,
              maxWidth: MediaQuery.of(context).size.width / 1.3,
              //maxHeight: messageModel.textOverFlow ? double.infinity : 500),
            ),
            child: CustomPaint(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(chatModel.text),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Text(
                      DateFormat('h:m - MM-dd')
                          .format(chatModel.timestamp!.toDate()),
                      style: TextStyle(fontSize: 12, color: Colors.black45),
                    ),
                  )
                ],
              ),
              painter: BubblePainter(
                me: isMe,
                background:
                    Theme.of(context).primaryColor.withRed(isMe ? 9 : 230),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
