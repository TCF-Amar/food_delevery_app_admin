import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/features/food/data/datasources/food_remote_data_source.dart';
import 'package:foodie_admin/features/food/domain/repositories/food_repository.dart';

class FoodRepositoryImpl implements FoodRepository {
  final FoodRemoteDataSource remoteDataSource;

  FoodRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<AppFailure, List<Map<String, dynamic>>>> fetchCategories() async {
    try {
      final categories = await remoteDataSource.fetchCategories();
      return Right(categories);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch categories: ${e.toString()}'));
    }
  }

  @override
  Future<Either<AppFailure, Map<String, dynamic>>> createCategory(String name) async {
    try {
      final category = await remoteDataSource.createCategory(name);
      return Right(category);
    } catch (e) {
      return Left(ServerFailure('Failed to create category: ${e.toString()}'));
    }
  }

  @override
  Future<Either<AppFailure, Map<String, dynamic>>> addFoodItem({
    required Map<String, dynamic> item,
    String? imagePath,
  }) async {
    try {
      final Map<String, dynamic> mutableItem = Map<String, dynamic>.from(item);
      
      // If a local image is provided, upload it first and set the imageUrl
      if (imagePath != null && imagePath.isNotEmpty) {
        final File imageFile = File(imagePath);
        final String imageUrl = await remoteDataSource.uploadFoodImage(imageFile);
        mutableItem['image_url'] = imageUrl;
      }
      
      final response = await remoteDataSource.addFoodItem(mutableItem);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure('Failed to save food item: ${e.toString()}'));
    }
  }

  @override
  Future<Either<AppFailure, List<Map<String, dynamic>>>> fetchFoodItems() async {
    try {
      final items = await remoteDataSource.fetchFoodItems();
      return Right(items);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch food items: ${e.toString()}'));
    }
  }

  @override
  Future<Either<AppFailure, void>> updateFoodItemAvailability(String id, bool isAvailable) async {
    try {
      await remoteDataSource.updateFoodItemAvailability(id, isAvailable);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to update availability: ${e.toString()}'));
    }
  }
}
