import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<AppFailure, UserEntity>> login({
    required String email,
    required String password,
  });
  Future<Either<AppFailure, void>> logout();
  Future<Either<AppFailure, bool>> checkLoginStatus();
}
