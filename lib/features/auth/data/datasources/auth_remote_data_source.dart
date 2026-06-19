import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:foodie_admin/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});
  Future<UserModel> register({
    required String email,
    required String password,
    required String name,
  });
  Future<void> logout();
  Future<bool> isUserLoggedIn();
  Future<bool> isProfileComplete();
  Future<void> updateRestaurantSettings(Map<String, dynamic> settings);
  Future<Map<String, dynamic>> fetchRestaurantSettings();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient _client;

  AuthRemoteDataSourceImpl(this._client);

  @override
  Future<UserModel> login(
      {required String email, required String password}) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
    if (response.user == null) {
      throw Exception('Login failed: User is null');
    }
    return UserModel.fromSupabase(response.user!);
  }

  @override
  Future<UserModel> register({
    required String email,
    required String password,
    required String name,
  }) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
      data: {
        'name': name,
      },
    );
    if (response.user == null) {
      throw Exception('Registration failed: User is null');
    }

    // Insert user registration data into restaurant_settings
    // We set restaurant_name to an empty string because the user will 
    // provide the actual restaurant name in the profile completion page.
    await _client.from('restaurant_settings').insert({
      'id': response.user!.id,
      'restaurant_name': '', 
      'email': email,
    });

    return UserModel.fromSupabase(response.user!);
  }

  @override
  Future<void> logout() async {
    await _client.auth.signOut();
  }

  @override
  Future<bool> isUserLoggedIn() async {
    return _client.auth.currentSession != null;
  }

  @override
  Future<bool> isProfileComplete() async {
    final user = _client.auth.currentUser;
    if (user == null) return false;

    final data = await _client
        .from('restaurant_settings')
        .select('is_complete')
        .eq('id', user.id)
        .single();

    return data['is_complete'] as bool? ?? false;
  }

  @override
  Future<void> updateRestaurantSettings(Map<String, dynamic> settings) async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');

    await _client
        .from('restaurant_settings')
        .update(settings)
        .eq('id', user.id);
  }

  @override
  Future<Map<String, dynamic>> fetchRestaurantSettings() async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');

    final data = await _client
        .from('restaurant_settings')
        .select()
        .eq('id', user.id)
        .single();

    return data;
  }
}
