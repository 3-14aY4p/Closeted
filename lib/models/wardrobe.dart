import 'package:closeted/models/garment.dart';
import 'package:hive_ce/hive.dart';
import 'package:material_ui/material_ui.dart';

class Wardrobe extends ChangeNotifier {
  // HIVE BOX
  final box = Hive.box<Garment>("LOCAL_BOX");

  // MAIN COLLECTION
  List<Garment> _wardrobe = [];

  // FAVORITES COLLECTION
  final List<Garment> _favorites = [];

  List<Garment> get favorites => _favorites;
  int get totalFavorites => favorites.length;

  List<Garment> get wardrobe => _wardrobe;
  int get totalGarments => wardrobe.length;

  // UPDATE LIST CONTENTS
  void retrieveWardrobe() async {
    _wardrobe = box.values.toList();
  }

  void updateWardrobe() async {
    _favorites.clear();
    retrieveWardrobe();
    for (Garment g in _wardrobe) {
      if (g.isFavourite) {
        addToFavorites(g);
      }
    }
    // half-assed fix lol
    await Future.delayed(const Duration(milliseconds: 100), () {});

    notifyListeners();
  }

  // MODIFY CONTENTS: WARDROBE
  void addToWardrobe(Garment garment) async {
    await box.add(garment);

    retrieveWardrobe();
    notifyListeners();
  }

  void removeFromWardrobe(Garment garment) async {
    if (garment.isFavourite) {
      removeFromFavorites(garment);
    }
    await box.delete(garment.key);

    retrieveWardrobe();
    notifyListeners();
  }

  void editGarment(Garment oldGarment, Garment newGarment) async {
    await box.put(oldGarment.key, newGarment);

    retrieveWardrobe();
    notifyListeners();
  }

  // MODIFY CONTENTS: FAVORITES
  void addToFavorites(Garment garment) {
    favorites.add(garment);
  }

  void removeFromFavorites(Garment garment) {
    favorites.remove(garment);
  }
}
