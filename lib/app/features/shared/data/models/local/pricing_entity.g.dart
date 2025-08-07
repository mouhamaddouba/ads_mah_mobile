// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pricing_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PricingEntityAdapter extends TypeAdapter<PricingEntity> {
  @override
  final int typeId = 25;

  @override
  PricingEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PricingEntity(
      id: fields[0] as String,
      createdAt: fields[1] as DateTime,
      updatedAt: fields[2] as DateTime?,
      deletedAt: fields[3] as DateTime?,
      createdById: fields[4] as String?,
      updatedById: fields[5] as String?,
      deletedById: fields[6] as String?,
      isVisible: fields[7] as bool,
      displayOrder: fields[8] as int,
      price: fields[9] as int,
      isFree: fields[10] as bool,
      availableWithParent: fields[11] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, PricingEntity obj) {
    writer
      ..writeByte(12)
      ..writeByte(9)
      ..write(obj.price)
      ..writeByte(10)
      ..write(obj.isFree)
      ..writeByte(11)
      ..write(obj.availableWithParent)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.createdAt)
      ..writeByte(2)
      ..write(obj.updatedAt)
      ..writeByte(3)
      ..write(obj.deletedAt)
      ..writeByte(4)
      ..write(obj.createdById)
      ..writeByte(5)
      ..write(obj.updatedById)
      ..writeByte(6)
      ..write(obj.deletedById)
      ..writeByte(7)
      ..write(obj.isVisible)
      ..writeByte(8)
      ..write(obj.displayOrder);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PricingEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
