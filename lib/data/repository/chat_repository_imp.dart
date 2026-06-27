import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/exception.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/data/data_source/remote/chat_remote_data_source.dart';
import 'package:eaqarat/data/model/chat_model.dart';
import 'package:eaqarat/domain/entity/chat_user.dart';
import 'package:eaqarat/domain/repository/chat_repository.dart';

class ChatRepositoryImp implements ChatRepository {
  final ChatRemoteDataSource _chatRemoteDataSource;

  ChatRepositoryImp(this._chatRemoteDataSource);

  @override
  Future<Either<Failure, List<ChatUser>>> getChatUsersInfo(
      List<int> ids) async {
    try {
      final result = await _chatRemoteDataSource.getChatUsersInfo(ids);

      return Right(result.map((e) => ChatUser.fromModel(e)).toList());
    } catch (e) {

      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Future<Either<Failure, List<ChatModel>>> getStoreChats(int id) async {
    try {
      final result = await _chatRemoteDataSource.getStoreChats(id);

      return Right(result);
    } catch (e) {
      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }

  @override
  Stream<List<ChatModel>> getOwnStoreChats(int id) {
    return _chatRemoteDataSource.getOwnChats(id);
  }

  @override
  Future<Either<Failure, void>> sendMessage(ChatModel chatModel) async {
    try {
      final result = await _chatRemoteDataSource.sendMessage(chatModel);

      return Right(result);
    } catch (e) {

      if (e is CustomException) {
        return Left(CustomFailure(e.message));
      } else {
        return Left(UnknownFailure());
      }
    }
  }
}
