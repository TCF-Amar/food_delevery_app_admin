import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/features/auth/domain/repositories/auth_repository.dart';

class CheckProfileCompletionUseCase implements UseCase<bool, NoParams> {
  final AuthRepository repository;

  CheckProfileCompletionUseCase(this.repository);

  @override
  Future<Either<AppFailure, bool>> call(NoParams params) {
    return repository.isProfileComplete();
  }
}
