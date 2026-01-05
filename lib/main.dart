import 'package:flutter/material.dart';
import 'package:housing_loc/Home.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
    await Supabase.initialize(
    url: 'https://qfvbiryoymffquagprwg.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFmdmJpcnlveW1mZnF1YWdwcndnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTY1MTA2NzAsImV4cCI6MjA3MjA4NjY3MH0.RJWszyeWWu7awBX9oWpZGpKzOjADWg_jfPTz0GTUHN4',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: Home(),
    );
  }
}
