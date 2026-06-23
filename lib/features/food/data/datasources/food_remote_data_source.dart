import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class FoodRemoteDataSource {
  Future<List<Map<String, dynamic>>> fetchCategories();
  Future<Map<String, dynamic>> createCategory(String name, {String? imageUrl});
  Future<Map<String, dynamic>> addFoodItem(Map<String, dynamic> item);
  Future<String> uploadFoodImage(File imageFile);
  Future<List<String>> uploadMultipleFoodImages(List<File> imageFiles);
  Future<List<Map<String, dynamic>>> fetchFoodItems();
  Future<void> updateFoodItemAvailability(String id, bool isAvailable);
  Future<Map<String, dynamic>> updateFoodItem(String id, Map<String, dynamic> item);
}

class FoodRemoteDataSourceImpl implements FoodRemoteDataSource {
  final SupabaseClient _client;

  FoodRemoteDataSourceImpl(this._client);

  @override
  Future<List<Map<String, dynamic>>> fetchCategories() async {
    final List<dynamic> response = await _client
        .from('categories')
        .select('id, name, image_url')
        .eq('is_active', true)
        .order('name', ascending: true);
    return List<Map<String, dynamic>>.from(response);
  }

  @override
  Future<Map<String, dynamic>> createCategory(String name, {String? imageUrl}) async {
    final response = await _client
        .from('categories')
        .insert({
          'name': name,
          if (imageUrl != null) 'image_url': imageUrl,
        })
        .select()
        .single();
    return Map<String, dynamic>.from(response);
  }

  @override
  Future<Map<String, dynamic>> addFoodItem(Map<String, dynamic> item) async {
    final response = await _client
        .from('food_items')
        .insert(item)
        .select()
        .single();
    return Map<String, dynamic>.from(response);
  }

  @override
  Future<String> uploadFoodImage(File imageFile) async {
    final fileBytes = await imageFile.readAsBytes();
    final String fileName = "food_${DateTime.now().millisecondsSinceEpoch}_${imageFile.path.split('/').last}";
    
    // Upload image to the 'food-images' bucket
    await _client.storage.from('food-images').uploadBinary(
          fileName,
          fileBytes,
          fileOptions: const FileOptions(
            cacheControl: '3600',
            upsert: false,
            contentType: 'image/jpeg',
          ),
        );

    // Get the public URL of the uploaded image
    final String imageUrl = _client.storage.from('food-images').getPublicUrl(fileName);
    return imageUrl;
  }

  @override
  Future<List<String>> uploadMultipleFoodImages(List<File> imageFiles) async {
    final List<Future<String>> uploadFutures = imageFiles.map((file) => uploadFoodImage(file)).toList();
    return await Future.wait(uploadFutures);
  }

  @override
  Future<List<Map<String, dynamic>>> fetchFoodItems() async {
    final response = await _client
        .from('food_items')
        .select('*, categories(name)')
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(response);
  }

  @override
  Future<void> updateFoodItemAvailability(String id, bool isAvailable) async {
    await _client
        .from('food_items')
        .update({'is_available': isAvailable})
        .eq('id', id);
  }

  @override
  Future<Map<String, dynamic>> updateFoodItem(String id, Map<String, dynamic> item) async {
    final response = await _client
        .from('food_items')
        .update(item)
        .eq('id', id)
        .select()
        .single();
    return Map<String, dynamic>.from(response);
  }
}
