import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/features/auth/domain/repositories/auth_repository.dart';

class UpdateProfileDetailsUseCase implements UseCase<void, UpdateProfileParams> {
  final AuthRepository repository;

  UpdateProfileDetailsUseCase(this.repository);

  @override
  Future<Either<AppFailure, void>> call(UpdateProfileParams params) {
    return repository.updateRestaurantSettings(params.settings);
  }
}

class UpdateProfileParams {
  final Map<String, dynamic> settings;

  UpdateProfileParams({required this.settings});
}
