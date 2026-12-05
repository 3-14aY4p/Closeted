class Garment {
  String name;
  String type; // enum: innerwear, top, bottom, footwear, accessory
  String material;
  String season; // enum: hot, cold
  String imgPath;
  bool isFavorite;

  Garment({
    required this.name,
    required this.type,
    required this.material,
    required this.season,
    required this.imgPath,
    this.isFavorite = false,
  });
}
