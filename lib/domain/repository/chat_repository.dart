import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/data/model/chat_model.dart';
import 'package:eaqarat/domain/entity/chat_user.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<ChatUser>>> getChatUsersInfo(List<int> ids);

  Future<Either<Failure, List<ChatModel>>> getStoreChats(int id);

  Stream<List<ChatModel>> getOwnStoreChats(int id);

  Future<Either<Failure, void>> sendMessage(ChatModel chatModel);
}
