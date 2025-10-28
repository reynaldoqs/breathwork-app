import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

String get kSupabaseUrl => dotenv.env['SUPABASE_URL'] ?? '';
String get kSupabaseAnonKey => dotenv.env['SUPABASE_ANON_KEY'] ?? '';

Future<void> initSupabase() async {
  await Supabase.initialize(url: kSupabaseUrl, anonKey: kSupabaseAnonKey);
}

final supabaseClient = Supabase.instance.client;
