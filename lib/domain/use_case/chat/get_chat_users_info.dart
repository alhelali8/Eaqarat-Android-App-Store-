import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/chat_user.dart';
import 'package:eaqarat/domain/repository/chat_repository.dart';

class GetChatUsersInfo extends UseCase<List<ChatUser>, List<int>> {
  final ChatRepository _chatRepository;

  GetChatUsersInfo(this._chatRepository);

  @override
  Future<Either<Failure, List<ChatUser>>> call(List<int> params) {
    return _chatRepository.getChatUsersInfo(params);
  }
}
