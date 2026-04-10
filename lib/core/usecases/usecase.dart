import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';

abstract class UseCase<Type, Params> {
  Future<Either<AppFailure, Type>> call(Params params);
}

class NoParams {}
