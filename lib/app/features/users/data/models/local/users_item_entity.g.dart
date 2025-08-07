// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_item_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UsersItemEntityAdapter extends TypeAdapter<UsersItemEntity> {
  @override
  final int typeId = 31;

  @override
  UsersItemEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UsersItemEntity(
      id: fields[0] as String,
      createdAt: fields[1] as DateTime,
      updatedAt: fields[2] as DateTime?,
      deletedAt: fields[3] as DateTime?,
      createdById: fields[4] as String?,
      updatedById: fields[5] as String?,
      deletedById: fields[6] as String?,
      isVisible: fields[7] as bool,
      displayOrder: fields[8] as int,
      nickName: fields[9] as String,
      email: fields[10] as String,
      phoneNumber: fields[11] as String,
    );
  }

  @override
  void write(BinaryWriter writer, UsersItemEntity obj) {
    writer
      ..writeByte(12)
      ..writeByte(9)
      ..write(obj.nickName)
      ..writeByte(10)
      ..write(obj.email)
      ..writeByte(11)
      ..write(obj.phoneNumber)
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
      other is UsersItemEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
