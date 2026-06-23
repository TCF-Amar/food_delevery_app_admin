import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/features/food/domain/repositories/food_repository.dart';

class CreateCategoryParams {
  final String name;
  final String? imagePath;

  CreateCategoryParams({required this.name, this.imagePath});
}

class CreateCategoryUseCase implements UseCase<Map<String, dynamic>, CreateCategoryParams> {
  final FoodRepository repository;

  CreateCategoryUseCase(this.repository);

  @override
  Future<Either<AppFailure, Map<String, dynamic>>> call(CreateCategoryParams params) {
    return repository.createCategory(params.name, imagePath: params.imagePath);
  }
}
