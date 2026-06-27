import 'dart:async';

import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/data/model/chat_model.dart';
import 'package:eaqarat/domain/repository/chat_repository.dart';

class GetOwnStoreChat extends StreamUseCase<List<ChatModel>, int> {
  final ChatRepository chatRepository;

  GetOwnStoreChat(this.chatRepository);

  @override
  Stream<List<ChatModel>> call(int params) {
    return chatRepository.getOwnStoreChats(params);
  }
}
