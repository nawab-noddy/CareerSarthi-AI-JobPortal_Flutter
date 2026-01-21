import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
// import 'screens/login_screen.dart'; // We will create this next

void main() async {
  // 1. Initialize Flutter Bindings
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Initialize Firebase
  await Firebase.initializeApp();

  // 3. Run App
  runApp(const CareerSarthiApp());
}

class CareerSarthiApp extends StatelessWidget {
  const CareerSarthiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CareerSarthi',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      // Placeholder until we build the Login UI
      home: const Scaffold(
        body: Center(
          child: Text(
            "CareerSarthi Setup Complete 🚀",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}