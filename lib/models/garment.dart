import 'dart:io';

class Garment {
  File imgFile;
  String name;
  String color;
  String category; // enum: innerwear, tops, bottoms, footwear, accessory
  String size; // enum: XS, S, M, L, XL, 2XL, 3XL, custom: ...
  List<String> materials;
  String brand;

  bool isFavourite;

  Garment({
    required this.imgFile,
    required this.name,
    required this.color,
    required this.category,
    required this.size,
    required this.materials,
    required this.brand,

    this.isFavourite = false,
  });

  void toggleFavorite(bool state) {
    isFavourite = state;
  }
}
