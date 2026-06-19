import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/features/auth/domain/repositories/auth_repository.dart';

class FetchRestaurantSettingsUseCase implements UseCase<Map<String, dynamic>, NoParams> {
  final AuthRepository repository;

  FetchRestaurantSettingsUseCase(this.repository);

  @override
  Future<Either<AppFailure, Map<String, dynamic>>> call(NoParams params) {
    return repository.fetchRestaurantSettings();
  }
}
