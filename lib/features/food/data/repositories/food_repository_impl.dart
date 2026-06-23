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
  Future<Either<AppFailure, Map<String, dynamic>>> createCategory(String name, {String? imagePath}) async {
    try {
      String? imageUrl;
      if (imagePath != null && imagePath.isNotEmpty) {
        imageUrl = await remoteDataSource.uploadFoodImage(File(imagePath));
      }
      final category = await remoteDataSource.createCategory(name, imageUrl: imageUrl);
      return Right(category);
    } catch (e) {
      return Left(ServerFailure('Failed to create category: ${e.toString()}'));
    }
  }

  @override
  Future<Either<AppFailure, Map<String, dynamic>>> addFoodItem({
    required Map<String, dynamic> item,
    List<String>? imagePaths,
  }) async {
    try {
      final Map<String, dynamic> mutableItem = Map<String, dynamic>.from(item);
      
      // If local images are provided, upload them first and set the combined imageUrls
      if (imagePaths != null && imagePaths.isNotEmpty) {
        final List<File> files = imagePaths.map((path) => File(path)).toList();
        final List<String> imageUrls = await remoteDataSource.uploadMultipleFoodImages(files);
        mutableItem['image_url'] = imageUrls.join(',');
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

  @override
  Future<Either<AppFailure, Map<String, dynamic>>> updateFoodItem({
    required String id,
    required Map<String, dynamic> item,
    List<String>? imagePaths,
    List<String>? originalImageUrls,
  }) async {
    try {
      final Map<String, dynamic> mutableItem = Map<String, dynamic>.from(item);
      final List<String> finalUrls = originalImageUrls != null
          ? List<String>.from(originalImageUrls)
          : [];

      // If new local images are provided, upload them and append their URLs
      if (imagePaths != null && imagePaths.isNotEmpty) {
        final List<File> files = imagePaths.map((path) => File(path)).toList();
        final List<String> newUrls = await remoteDataSource.uploadMultipleFoodImages(files);
        finalUrls.addAll(newUrls);
      }

      // If we ended up with images, join them; otherwise set image_url to null
      if (finalUrls.isNotEmpty) {
        mutableItem['image_url'] = finalUrls.join(',');
      } else {
        mutableItem['image_url'] = null;
      }

      final response = await remoteDataSource.updateFoodItem(id, mutableItem);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure('Failed to update food item: ${e.toString()}'));
    }
  }
}
