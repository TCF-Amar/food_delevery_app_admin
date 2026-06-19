import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<AppFailure, UserEntity>> login({
    required String email,
    required String password,
  });
  Future<Either<AppFailure, UserEntity>> register({
    required String email,
    required String password,
    required String name,
  });
  Future<Either<AppFailure, void>> logout();
  Future<Either<AppFailure, bool>> checkLoginStatus();
  Future<Either<AppFailure, bool>> isProfileComplete();
  Future<Either<AppFailure, void>> updateRestaurantSettings(Map<String, dynamic> settings);
  Future<Either<AppFailure, Map<String, dynamic>>> fetchRestaurantSettings();
}
