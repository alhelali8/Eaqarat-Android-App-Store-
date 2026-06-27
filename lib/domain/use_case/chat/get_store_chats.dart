import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/data/model/chat_model.dart';
import 'package:eaqarat/domain/repository/chat_repository.dart';

class GetStoreChats extends UseCase<List<ChatModel>, int> {
  final ChatRepository chatRepository;

  GetStoreChats(this.chatRepository);

  @override
  Future<Either<Failure, List<ChatModel>>> call(int params) {
    return chatRepository.getStoreChats(params);
  }
}
