// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserEntityAdapter extends TypeAdapter<UserEntity> {
  @override
  final int typeId = 28;

  @override
  UserEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserEntity(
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
      image: fields[12] as MediaEntity?,
      info: fields[13] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, UserEntity obj) {
    writer
      ..writeByte(14)
      ..writeByte(9)
      ..write(obj.nickName)
      ..writeByte(10)
      ..write(obj.email)
      ..writeByte(11)
      ..write(obj.phoneNumber)
      ..writeByte(12)
      ..write(obj.image)
      ..writeByte(13)
      ..write(obj.info)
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
      other is UserEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
