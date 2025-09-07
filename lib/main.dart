import 'package:flutter/material.dart';
import 'package:gaming_flutter/login_page.dart';
import 'package:provider/provider.dart';
import 'package:gaming_flutter/models/cart_model.dart';
import 'package:gaming_flutter/splash_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartModel(),
      child: MaterialApp(
        home: const SplashScreen(),
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark(),
      ),
    );
  }
}