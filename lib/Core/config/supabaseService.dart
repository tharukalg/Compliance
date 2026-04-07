import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class SupabaseService {
  // CHANGE: Use a getter so the instance can access the client
  SupabaseClient get client => Supabase.instance.client;

  static Future<void> init() async {
    final url = dotenv.env['PROJECT_URL'] ?? '';
    final anonKey = dotenv.env['anonKey'] ?? '';

    await Supabase.initialize(
      url: url,
      anonKey: anonKey,
    );
    // No need to manually assign 'client' variable anymore
  }
}