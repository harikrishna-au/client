// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_user.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BusinessUserAdapter extends TypeAdapter<BusinessUser> {
  @override
  final int typeId = 0;

  @override
  BusinessUser read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BusinessUser(
      id: fields[0] as String,
      username: fields[1] as String,
      businessId: fields[2] as String,
      role: fields[3] as UserRole,
    );
  }

  @override
  void write(BinaryWriter writer, BusinessUser obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.username)
      ..writeByte(2)
      ..write(obj.businessId)
      ..writeByte(3)
      ..write(obj.role);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BusinessUserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
