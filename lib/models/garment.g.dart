// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'garment.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GarmentAdapter extends TypeAdapter<Garment> {
  @override
  final typeId = 0;

  @override
  Garment read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Garment(
      imgPath: fields[0] as String,
      name: fields[1] as String,
      color: fields[2] as String,
      category: fields[3] as String,
      size: fields[4] as String,
      materials: fields[5] as String,
      brand: fields[6] as String,
      isFavourite: fields[7] == null ? false : fields[7] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Garment obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.imgPath)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.color)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.size)
      ..writeByte(5)
      ..write(obj.materials)
      ..writeByte(6)
      ..write(obj.brand)
      ..writeByte(7)
      ..write(obj.isFavourite);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GarmentAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
