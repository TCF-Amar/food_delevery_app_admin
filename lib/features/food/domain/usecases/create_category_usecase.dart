import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/features/food/domain/repositories/food_repository.dart';

class CreateCategoryUseCase implements UseCase<Map<String, dynamic>, String> {
  final FoodRepository repository;

  CreateCategoryUseCase(this.repository);

  @override
  Future<Either<AppFailure, Map<String, dynamic>>> call(String categoryName) {
    return repository.createCategory(categoryName);
  }
}
