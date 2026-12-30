import 'package:e_learning/core/network/supabase_client.dart';
import 'package:e_learning/screens/app/App.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: SupabaseService.url,
    anonKey: SupabaseService.anonKey,
  );
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}