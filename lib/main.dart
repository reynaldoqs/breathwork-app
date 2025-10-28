import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dart_openai/dart_openai.dart';

import 'app/app.dart';
import 'core/services/supabase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  await dotenv.load(fileName: '.env');

  // Initialize services
  await initSupabase();

  // Configure OpenAI
  OpenAI.apiKey = dotenv.env['OPENAI_API_KEY'] ?? '';

  runApp(const ProviderScope(child: BreathingApp()));
}
