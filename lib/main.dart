import 'package:closeted/models/wardrobe.dart';
import 'package:closeted/pages/favorites_page.dart';
import 'package:flutter/material.dart';
import 'package:closeted/pages/home_page.dart';
import 'package:closeted/pages/intro_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Wardrobe(),
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: "Poppins"),

      home: const IntroPage(),
      routes: {
        '/intropage': (context) => const IntroPage(),
        '/homepage': (context) => const HomePage(),
        '/favoritespage': (context) => const FavoritesPage(),
      },
    );
  }
}
