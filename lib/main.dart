import 'package:closeted/models/garment.dart';
import 'package:closeted/models/wardrobe.dart';
import 'package:closeted/pages/favorites_page.dart';
import 'package:closeted/pages/home_page.dart';
import 'package:closeted/pages/intro_page.dart';
import 'package:closeted/pages/new_garment_page.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(GarmentAdapter());
  await Hive.openBox<Garment>("LOCAL_BOX");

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
        '/newgarmentpage': (context) => const NewGarmentPage(),
      },
    );
  }
}
