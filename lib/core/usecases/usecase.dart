import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';

abstract class UseCase<T, Params> {
  Future<Either<AppFailure, T>> call(Params params);
}

class NoParams {}
