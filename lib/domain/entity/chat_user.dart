import 'package:eaqarat/data/model/chat_model.dart';
import 'package:eaqarat/data/model/chat_user_model.dart';

class ChatUser extends ChatUserModel {
  final List<ChatModel> chats = [];

  ChatUser({required int id, required String name, required String image})
      : super(id: id, name: name, image: image);

  factory ChatUser.fromModel(ChatUserModel chatUserModel) => ChatUser(
      id: chatUserModel.id,
      name: chatUserModel.name,
      image: chatUserModel.image);
}
