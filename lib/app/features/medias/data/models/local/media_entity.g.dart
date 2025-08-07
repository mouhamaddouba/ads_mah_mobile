// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MediaEntityAdapter extends TypeAdapter<MediaEntity> {
  @override
  final int typeId = 20;

  @override
  MediaEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MediaEntity(
      id: fields[0] as String,
      createdAt: fields[1] as DateTime,
      updatedAt: fields[2] as DateTime?,
      deletedAt: fields[3] as DateTime?,
      createdById: fields[4] as String?,
      updatedById: fields[5] as String?,
      deletedById: fields[6] as String?,
      isVisible: fields[7] as bool,
      displayOrder: fields[8] as int,
      url: fields[9] as String,
      uniqueName: fields[11] as String,
      name: fields[10] as String,
      size: fields[12] as int,
      type: fields[13] as String,
      isProtected: fields[14] as bool,
      isEncrypted: fields[16] as bool,
      isPublic: fields[17] as bool,
      fullUrl: fields[15] as String,
    );
  }

  @override
  void write(BinaryWriter writer, MediaEntity obj) {
    writer
      ..writeByte(18)
      ..writeByte(9)
      ..write(obj.url)
      ..writeByte(11)
      ..write(obj.uniqueName)
      ..writeByte(10)
      ..write(obj.name)
      ..writeByte(12)
      ..write(obj.size)
      ..writeByte(13)
      ..write(obj.type)
      ..writeByte(14)
      ..write(obj.isProtected)
      ..writeByte(16)
      ..write(obj.isEncrypted)
      ..writeByte(17)
      ..write(obj.isPublic)
      ..writeByte(15)
      ..write(obj.fullUrl)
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
      other is MediaEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
