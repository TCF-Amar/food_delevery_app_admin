import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseServices {
  SupabaseClient get client => Supabase.instance.client;

  static Future<void> init() async {
    try {
      await Supabase.initialize(
        url: "https://nuxeozrvfickvpgakkiu.supabase.co",
        anonKey:
            "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im51eGVvenJ2Zmlja3ZwZ2Fra2l1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzQ2Nzg0OTQsImV4cCI6MjA5MDI1NDQ5NH0.G8yHAAjKWUYqxcbtY-udZQQyJ8xm_smTo6LoFYY6AoM",
      );
      debugPrint("Supabase initialized successfully");
    } catch (e) {
      debugPrint("Supabase Initialization Error: ${e.toString()}");
    }
  }
}
