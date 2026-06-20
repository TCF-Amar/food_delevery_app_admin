import 'package:supabase_flutter/supabase_flutter.dart';

class HomeRemoteDatasourse {
  final SupabaseClient _client;

  HomeRemoteDatasourse(this._client);

  Future<void> setOnlineStatus({required bool isOnline}) async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) {
        throw Exception('User is not authenticated');
      }

      await _client.from('restaurant_settings').update({
        'is_open': isOnline,
      }).eq('id', user.id);
    } catch (e) {
      rethrow;
    }
  }

  RealtimeChannel getOnlineStatusChannel({
    required void Function(PostgresChangePayload payload) onUpdate,
  }) {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw Exception('User is not authenticated');
    }

    return _client
        .channel('public:restaurant_settings:id=eq.${user.id}')
        .onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'restaurant_settings',
          callback: onUpdate,
        );
  }
}
