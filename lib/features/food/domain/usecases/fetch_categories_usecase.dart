import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/features/food/domain/repositories/food_repository.dart';

class FetchCategoriesUseCase implements UseCase<List<Map<String, dynamic>>, NoParams> {
  final FoodRepository repository;

  FetchCategoriesUseCase(this.repository);

  @override
  Future<Either<AppFailure, List<Map<String, dynamic>>>> call(NoParams params) {
    return repository.fetchCategories();
  }
}
