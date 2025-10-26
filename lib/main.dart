import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/product_screen.dart';
import 'screens/developer_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Advanced Navigation Demo',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        fontFamily: 'Phetsarath OT', 
      ),
  
      initialRoute: '/', 
      routes: {

        '/': (context) => const HomeScreen(),
        '/products': (context) => const ProductScreen(),
        '/developer': (context) => const DeveloperScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}