class Garment {
  String imgPath;
  String name;
  String color;
  String type; // enum: innerwear, tops, bottoms, footwear, accessory
  String size; // enum: XS, S, M, L, XL, 2XL, 3XL, custom: ...
  List<String> materials;
  String brand;

  bool isFavourite;

  Garment({
    required this.imgPath,
    required this.name,
    required this.color,
    required this.type,
    required this.size,
    required this.materials,
    required this.brand,

    this.isFavourite = false,
  });

  void toggleFavorite() {
    isFavourite = !isFavourite;
  }
}
