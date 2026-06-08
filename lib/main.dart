import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:bhive/core/routes/app_router.dart';
import 'package:bhive/core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://mpcqcsoadfsqvcsxplti.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1wY3Fjc29hZGZzcXZjc3hwbHRpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODA1NjcxNzEsImV4cCI6MjA5NjE0MzE3MX0.v53q0td2x1Xcg62pTVf6ZNEzT-EJvZYd22RJ5yRsq4k',
  );

  runApp(const ProviderScope(
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'BHive',
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}