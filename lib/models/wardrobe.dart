import 'dart:io';

import 'package:closeted/models/garment.dart';
import 'package:material_ui/material_ui.dart';

class Wardrobe extends ChangeNotifier {
  // MAIN COLLECTION
  final List<Garment> _wardrobe = [
    Garment(
      imgFile: File("lib/assets/images/samples/shirt_1.jpg"),
      name: "Black Shirt",
      color: "Black",
      category: "Tops",
      size: "L",
      materials: "Cotton, Polyester",
      brand: "(Unknown)",
    ),
    Garment(
      imgFile: File("lib/assets/images/samples/pants_1.jpg"),
      name: "Beige Slacks",
      color: "Beige",
      category: "Bottoms",
      size: "XL",
      materials: "(Unknown)",
      brand: "(Unknown)",
    ),
    Garment(
      imgFile: File("lib/assets/images/samples/shoes_1.jpg"),
      name: "Beige Converse",
      color: "Beige",
      category: "Footwear",
      size: "39",
      materials: "Canvas",
      brand: "Sketchers",
    ),
    Garment(
      imgFile: File("lib/assets/images/samples/shirt_2.jpg"),
      name: "White Shirt",
      color: "White",
      category: "Tops",
      size: "XL",
      materials: "Cotton, Polyester",
      brand: "(Unknown)",
    ),
    Garment(
      imgFile: File("lib/assets/images/samples/pants_2.jpg"),
      name: "Orange Slacks",
      color: "Orange",
      category: "Bottoms",
      size: "L",
      materials: "(Unknown)",
      brand: "(Unknown)",
    ),
    Garment(
      imgFile: File("lib/assets/images/samples/shoes_2.jpg"),
      name: "Red Rubber Shoes",
      color: "Red",
      category: "Footwear",
      size: "39",
      materials: "Rubber",
      brand: "Nike",
    ),
    Garment(
      imgFile: File("lib/assets/images/samples/shirt_3.jpg"),
      name: "Pink Shirt",
      color: "Pink",
      category: "Tops",
      size: "XXL",
      materials: "Cotton, Polyester",
      brand: "(Unknown)",
    ),
    Garment(
      imgFile: File("lib/assets/images/samples/pants_3.jpg"),
      name: "Orange Slacks",
      color: "Orange",
      category: "Bottoms",
      size: "L",
      materials: "(Unknown)",
      brand: "(Unknown)",
    ),
    Garment(
      imgFile: File("lib/assets/images/samples/shoes_3.jpg"),
      name: "Black Converse",
      color: "Black",
      category: "Footwear",
      size: "39",
      materials: "Canvas",
      brand: "Sketchers",
    ),
  ];

  // FAVORITES COLLECTION
  final List<Garment> _favorites = [];

  List<Garment> get favorites => _favorites;
  int get totalFavorites => favorites.length;

  int get totalGarments => wardrobe.length;
  List<Garment> get wardrobe => _wardrobe;

  // MODIFY CONTENTS: WARDROBE
  void addToWardrobe(Garment garment) {
    wardrobe.add(garment);
    notifyListeners();
  }
  void removeFromWardrobe(Garment garment) {
    if (favorites.contains(garment)) {
      removeFromFavorites(garment);
    }
    wardrobe.remove(garment);
    notifyListeners();
  }
  void editGarment(Garment oldGarment, Garment newGarment) {
    int index = wardrobe.indexOf(oldGarment);
    wardrobe.removeAt(index);
    wardrobe.insert(index, newGarment);

    notifyListeners();
  }

  // MODIFY CONTENTS: FAVORITES
  void addToFavorites(Garment garment) {
    favorites.add(garment);
    notifyListeners();
  }
  void removeFromFavorites(Garment garment) {
    favorites.remove(garment);
    notifyListeners();
  }

}
