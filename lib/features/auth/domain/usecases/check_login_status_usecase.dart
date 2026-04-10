import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/features/auth/domain/repositories/auth_repository.dart';

class CheckLoginStatusUseCase implements UseCase<bool, NoParams> {
  final AuthRepository repository;

  CheckLoginStatusUseCase(this.repository);

  @override
  Future<Either<AppFailure, bool>> call(NoParams params) {
    return repository.checkLoginStatus();
  }
}
