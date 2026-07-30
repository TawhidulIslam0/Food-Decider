import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'loginscreen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const FoodDeciderApp());
}

class FoodDeciderApp extends StatelessWidget {
  const FoodDeciderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Decider',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF4B2E83),  
          secondary: Color(0xFFF2E9FF),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF9F7FC),
      ),
      home: const LoginScreen(), 
    );
  }
}
