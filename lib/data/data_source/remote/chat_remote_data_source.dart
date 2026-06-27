import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eaqarat/Helper/request.dart';
import 'package:eaqarat/data/model/chat_model.dart';
import 'package:eaqarat/data/model/chat_user_model.dart';

abstract class ChatRemoteDataSource {
  Future<List<ChatUserModel>> getChatUsersInfo(List<int> ids);

  Future<List<ChatModel>> getStoreChats(int id);

  Stream<List<ChatModel>> getOwnChats(int id);

  Future<void> sendMessage(ChatModel chatModel);
}

class ChatRemoteDataSourceImp implements ChatRemoteDataSource {
  final Request _request;

  ChatRemoteDataSourceImp(this._request);

  @override
  Future<List<ChatUserModel>> getChatUsersInfo(List<int> ids) async {
    final result = await _request(
        path: 'user/Info', method: RequestMethod.POST, data: {'ids': ids});

    return (result['userData'] as List)
        .map((e) => ChatUserModel.fromMap(e))
        .toList();
  }

  Future<List<ChatModel>> getStoreChats(int id) async {
    final chats = await FirebaseFirestore.instance
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .where('sender', isEqualTo: id)
        .get();

    final chats2 = await FirebaseFirestore.instance
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .where('to', isEqualTo: id)
        .get();

    return chats.docs
        .map(
          (e) => ChatModel.fromMap(e.id, e.data()),
        )
        .toList()
      ..addAll(chats2.docs
          .map(
            (e) => ChatModel.fromMap(e.id, e.data()),
          )
          .toList());
  }

  @override
  Stream<List<ChatModel>> getOwnChats(int id) {
    return FirebaseFirestore.instance
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .where('to', isEqualTo: id)
        .snapshots()
        .transform(
      StreamTransformer.fromHandlers(
        handleData: (docSnap, sink) {
          print(docSnap.docs.length);
          sink.add(docSnap.docs
              .map((e) => ChatModel.fromMap(e.id, e.data()))
              .toList());
        },
      ),
    );
  }

  @override
  Future<void> sendMessage(ChatModel chatModel) async {
    await FirebaseFirestore.instance
        .collection('messages')
        .add(chatModel.toMap());
  }
}
