import 'package:hive_ce_flutter/hive_ce_flutter.dart';

part 'garment.g.dart';

@HiveType(typeId: 0)
class Garment extends HiveObject {
  @HiveField(0)
  String imgPath;

  @HiveField(1)
  String name;

  @HiveField(2)
  String color;

  @HiveField(3)
  String category;

  @HiveField(4)
  String size;

  @HiveField(5)
  String materials;

  @HiveField(6)
  String brand;

  @HiveField(7)
  bool isFavourite;

  Garment({
    required this.imgPath,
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
