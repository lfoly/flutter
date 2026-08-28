import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'homepage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://zrhczsyboetqfqbqqvou.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InpyaGN6c3lib2V0cWZxYnFxdm91Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk1NTI5ODQsImV4cCI6MjA4NTEyODk4NH0.5BS0TpsG6zFtX4hdP9udzBvKFzkJo31b_uZG9KFRhEM',
  );

  print('SUPABASE URL: ${Supabase.instance.client.supabaseUrl}');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Supabase Storage App',
      theme: ThemeData(colorSchemeSeed: Colors.green),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
