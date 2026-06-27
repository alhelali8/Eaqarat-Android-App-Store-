import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/data/model/chat_model.dart';
import 'package:eaqarat/domain/repository/chat_repository.dart';

class SendMessage extends UseCase<void, ChatModel> {
  final ChatRepository _chatRepository;

  SendMessage(this._chatRepository);

  @override
  Future<Either<Failure, void>> call(ChatModel params) {
    return _chatRepository.sendMessage(params);
  }
}
