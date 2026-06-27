import 'package:eaqarat/app/modules/chat/controllers/main_chat_controller.dart';
import 'package:eaqarat/data/data_source/remote/chat_remote_data_source.dart';
import 'package:eaqarat/data/repository/chat_repository_imp.dart';
import 'package:eaqarat/domain/repository/chat_repository.dart';
import 'package:eaqarat/domain/use_case/chat/get_chat_users_info.dart';
import 'package:eaqarat/domain/use_case/chat/get_own_store_chats.dart';
import 'package:eaqarat/domain/use_case/chat/get_store_chats.dart';
import 'package:eaqarat/domain/use_case/chat/send_message.dart';
import 'package:get/get.dart';

class MainChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainChatController());

    Get.lazyPut<ChatRemoteDataSource>(
      () => ChatRemoteDataSourceImp(Get.find()),
    );

    Get.lazyPut<ChatRepository>(
      () => ChatRepositoryImp(Get.find()),
    );

    Get.lazyPut(
      () => GetChatUsersInfo(Get.find()),
    );

    Get.lazyPut(
      () => GetStoreChats(Get.find()),
    );

    Get.lazyPut(
      () => GetOwnStoreChat(Get.find()),
    );

    Get.lazyPut(
      () => SendMessage(Get.find()),
    );
  }
}
