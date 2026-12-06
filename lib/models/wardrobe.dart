import 'package:closeted/models/garment.dart';
import 'package:material_ui/material_ui.dart';

class Wardrobe extends ChangeNotifier {
  // MAIN COLLECTION
  final List<Garment> _wardrobe = [
    // Garment(
    //   imgFile: File("lib/assets/images/samples/shirt_1.jpg"),
    //   name: "Black Shirt",
    //   color: "Black",
    //   category: "Tops",
    //   size: "XL",
    //   materials: ["Cotton", "Polyester"],
    //   brand: "(Unknown)",
    // ),
    // Garment(
    //   imgFile: File("lib/assets/images/samples/pants_1.jpg"),
    //   name: "Beige Slacks",
    //   color: "Beige",
    //   category: "Bottoms",
    //   size: "L",
    //   materials: [],
    //   brand: "(Unknown)",
    // ),
    // Garment(
    //   imgFile: File("lib/assets/images/samples/shoes_1.jpg"),
    //   name: "Beige Converse",
    //   color: "Beige",
    //   category: "Footwear",
    //   size: "39",
    //   materials: ["Canvas"],
    //   brand: "Sketchers",
    // ),
  ];

  // FAVORITES COLLECTION
  final List<Garment> _favorites = [];

  List<Garment> get favorites => _favorites;
  int get totalFavorites => favorites.length;

  int get totalGarments => wardrobe.length;
  List<Garment> get wardrobe => _wardrobe;

  // MODIFY CONTENTS: FAVORITES
  void addToFavorites(Garment garment) {
    favorites.add(garment);
    notifyListeners();
  }

  // MODIFY CONTENTS: WARDROBE
  void addToWardrobe(Garment garment) {
    wardrobe.add(garment);
    notifyListeners();
  }

  void removeFromFavorites(Garment garment) {
    favorites.remove(garment);
    notifyListeners();
  }

  void removeFromWardrobe(Garment garment) {
    wardrobe.remove(garment);
    notifyListeners();
  }
}
