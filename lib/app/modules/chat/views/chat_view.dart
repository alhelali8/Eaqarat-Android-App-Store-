import 'package:eaqarat/app/modules/chat/controllers/main_chat_controller.dart';
import 'package:eaqarat/app/modules/chat/views/componet/message_widget.dart';
import 'package:eaqarat/domain/entity/chat_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatView extends StatelessWidget {
  final ChatUser chatUser;

  final _mainChatController = Get.find<MainChatController>();

  ChatView(this.chatUser);

  final textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('محادثة'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              final messages = _mainChatController.chatUsers
                  .firstWhereOrNull((e) => e.id == chatUser.id);
              return ListView.builder(
                  itemCount: messages?.chats.length ?? 0,
                  itemBuilder: (_, index) => MessageWidget(
                      chatModel: messages!.chats[index],
                      isMe: _mainChatController.userData!.id ==
                          messages.chats[index].sender));
            }),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: MediaQuery.of(context).size.height * 0.1,
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(10),
                      child: TextField(
                        controller: textController,
                        decoration: InputDecoration(
                          hintText: 'Type your message',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: 50,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        if (textController.text.isNotEmpty) {
                          _mainChatController.sendMessage(
                              chatUser, textController.text);
                          textController.clear();
                        }
                      },
                      child: Icon(
                        Icons.send,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
} /*
CustomSendMessageUI(sendMsgTxt: "Do you want to book a table?"),
CustomReceivedMessageUI(receivedMsgTxt: "Yes"),
CustomSendMessageUI(sendMsgTxt: "Our continental cusine offer you the best food."),
CustomReceivedMessageUI(receivedMsgTxt: "Nice"),
CustomSendMessageUI(sendMsgTxt: "Do you want to see our menu?"),
CustomReceivedMessageUI(receivedMsgTxt: "I already checked"),
CustomSendMessageUI(sendMsgTxt: "Okay. Shall we continue with the table reservation?"),
CustomReceivedMessageUI(receivedMsgTxt: "Yes"),
CustomSendMessageUI(sendMsgTxt: "We are open 11:00 am to 10:00 pm from Mon to Sun."),
CustomReceivedMessageUI(receivedMsgTxt: "That’s good"),
CustomSendMessageUI(sendMsgTxt: "What time would you like to come?"),*/
