import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eaqarat/app/modules/chat/controllers/main_chat_controller.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/entity/chat_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class MainChatView extends GetView<MainChatController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('المحادثات'),
        centerTitle: true,
      ),

      body: Obx(
        () => controller.isLoading
            ? Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : controller.chatUsers.isEmpty
                ? Center(
                    child: TextButton(
                      child: Text('لا يوجد بيانات اضغط لاعادة التحميل'),
                      onPressed: controller.getChats,
                    ),
                  )
                : ListView.builder(
                    itemCount: controller.chatUsers.length,
                    itemBuilder: (_, index) =>
                        _buildUserChat(controller.chatUsers[index]),
                  ),
      ),
    );
  }

  Widget _buildUserChat(ChatUser chatUser) {

    return ListTile(
      leading: CircleAvatar(
        radius: 50,
        backgroundColor: Colors.blue,
      ),
      title: Text(
        chatUser.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        chatUser.chats.isNotEmpty ? chatUser.chats.last.text : '',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(chatUser.chats.isNotEmpty
          ? DateFormat('h:m - MM-dd')
              .format(chatUser.chats.last.timestamp!.toDate())
          : ''),
      onTap: () => Get.toNamed(Routes.CHAT, arguments: chatUser),
    );
  }
}
