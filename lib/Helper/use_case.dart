import 'dart:async';

import 'package:dartz/dartz.dart';
import 'failure.dart';

abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

abstract class NormalUseCase<Type, Params> {
  Future<Type> call(Params params);
}

abstract class StreamUseCase<Type, Params> {
  Stream<Type> call(Params params);
}

abstract class NoFutureUseCase<Type, Params> {
  Type call(Params params);
}

class NoParams {}

class NoType {}
