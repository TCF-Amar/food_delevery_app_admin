import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:foodie_admin/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  
  Future<UserModel> login({required String email, required String password});
  Future<void> logout();
  Future<bool> isUserLoggedIn();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient _client;

  AuthRemoteDataSourceImpl(this._client);

  @override
  Future<UserModel> login({required String email, required String password}) async {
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
  Future<void> logout() async {
    await _client.auth.signOut();
  }

  @override
  Future<bool> isUserLoggedIn() async {
    return _client.auth.currentSession != null;
  }
}
