import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz_unsafe.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/data/model/chat_model.dart';
import 'package:eaqarat/domain/entity/chat_user.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/chat/get_chat_users_info.dart';
import 'package:eaqarat/domain/use_case/chat/get_own_store_chats.dart';
import 'package:eaqarat/domain/use_case/chat/get_store_chats.dart';
import 'package:eaqarat/domain/use_case/chat/send_message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainChatController extends GetxController {
  final _getStoreChats = GetStoreChats(Get.find());
  final _getOwnStoreChat = GetOwnStoreChat(Get.find());
  final _getChatUsersInfo = GetChatUsersInfo(Get.find());
  final _sendMessage = SendMessage(Get.find());
  final _getUserData = GetUserDataLocally(Get.find());

  final _isLoading = Rx(true);
  final _chatUsers = RxList<ChatUser>();

  StreamSubscription? chatStreamSubscription;
  UserData? userData;

  List<ChatUser> get chatUsers => _chatUsers;

  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    super.onInit();
    userData = _getUserData(NoParams());
    getChats();
  }

  void getChats() async {
    if (userData != null) {
      if (!isLoading) _isLoading.value = true;
      chatStreamSubscription?.cancel();

      (await _getStoreChats(userData!.id)).fold(
        _handleFailure,
        (r) {
          for (final m in r) {
            _handleChats(m);
          }
          _getUsersData();
        },
      );

      chatStreamSubscription = _getOwnStoreChat(userData!.id).listen(
        (chat) {
          for (final m in chat) {
            _handleChats(m);
          }
          _getUsersData();
        },
      );
      if (isLoading) _isLoading.value = false;
    }
  }

  void _handleChats(ChatModel chatModel) {
    final isMe = chatModel.sender == userData?.id;

    if (isMe) {
      final user = chatUsers.firstWhereOrNull((e) => e.id == chatModel.to);
      if (user != null) {
        if (user.chats.firstWhereOrNull((e) => e.id == chatModel.id) == null)
          user.chats.add(chatModel);
      } else {
        final to = ChatUser(id: chatModel.to, name: '', image: '');
        to.chats.add(chatModel);
        _chatUsers.add(to);
      }
    } else {
      final user = chatUsers.firstWhereOrNull((e) => e.id == chatModel.sender);

      if (user != null) {
        if (user.chats.firstWhereOrNull((e) => e.id == chatModel.id) == null)
          user.chats.add(chatModel);
      } else {
        final to = ChatUser(id: chatModel.sender, name: '', image: '');
        to.chats.add(chatModel);
        _chatUsers.add(to);
      }
    }
    _chatUsers.refresh();
  }

  void _getUsersData() async {
    final ids =
        chatUsers.where((e) => e.name.isEmpty).map((e) => e.id).toList();

    if (ids.isNotEmpty) {
      (await _getChatUsersInfo(ids)).fold(_handleFailure, (r) {
        r.forEach((user) {
          final _user = chatUsers.firstWhereOrNull((e) => e.id == user.id);

          if (_user != null) {
            _user.name = user.name;
            _user.image = user.image;
          }
        });
        _chatUsers.refresh();
      });
    }
  }

  void sendMessage(ChatUser chatUser, String text) async {
    final chat = ChatModel(
        sender: userData!.id,
        text: text,
        to: chatUser.id,
        timestamp: Timestamp.now(),
        id: '');
    (_sendMessage(chat));
    final user = chatUsers.firstWhereOrNull((e) => e.id == chatUser.id);
    if (user != null) {
      user.chats.add(chat);
      _chatUsers.refresh();
    } else {
      chatUser.chats.add(chat);
      _chatUsers.add(chatUser);
    }
  }

  void _handleFailure(Failure failure) {
    if (_isLoading.value) _isLoading.value = false;

    Get.snackbar(
      'خطأ',
      failure is CustomFailure ? failure.message : 'خطأ غير معروف',
      backgroundColor: Colors.red,
      colorText: Colors.white,
      duration: Duration(seconds: 30),
      snackPosition: SnackPosition.TOP,
    );
  }

  @override
  void onClose() {
    super.onClose();
    chatStreamSubscription?.cancel();
  }
}
