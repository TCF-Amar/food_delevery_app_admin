import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/features/food/domain/repositories/food_repository.dart';

class UpdateFoodItemAvailabilityUseCase implements UseCase<void, UpdateFoodItemAvailabilityParams> {
  final FoodRepository repository;

  UpdateFoodItemAvailabilityUseCase(this.repository);

  @override
  Future<Either<AppFailure, void>> call(UpdateFoodItemAvailabilityParams params) {
    return repository.updateFoodItemAvailability(params.id, params.isAvailable);
  }
}

class UpdateFoodItemAvailabilityParams {
  final String id;
  final bool isAvailable;

  UpdateFoodItemAvailabilityParams({
    required this.id,
    required this.isAvailable,
  });
}
