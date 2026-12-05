import 'package:closeted/themes/colors.dart';
import 'package:flutter/material.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        toolbarHeight: 88,
        elevation: 0,
        title: Text(
          "Favorites",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight(600)),
        ),
        centerTitle: true,
      ),
    );
  }
}
