import 'package:flutter/material.dart';
import 'screens/register_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'models/user_model.dart'; // import เพื่อใช้ User model
import 'screens/profile_screen.dart'; // <<< import ProfileScreen >>>

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form & Navigation Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),

      initialRoute: '/login',

      // กำหนด Named Routes
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        // Note: /home and /profile use onGenerateRoute to handle arguments
      },

      // ใช้สำหรับ routes ที่ต้องรับ arguments
      onGenerateRoute: (settings) {
        final args = settings.arguments;
        if (settings.name == '/home') {
          return MaterialPageRoute(
            builder: (context) => HomeScreen(user: args),
          );
        }
        // <<< เพิ่ม Route สำหรับ Profile >>>
        else if (settings.name == '/profile' && args is User) {
          return MaterialPageRoute(
            builder: (context) => ProfileScreen(user: args),
          );
        }
        // <<< จบ Route สำหรับ Profile >>>
        return null;
      },
    );
  }
}
