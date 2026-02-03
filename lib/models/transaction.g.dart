// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BillTransactionAdapter extends TypeAdapter<BillTransaction> {
  @override
  final int typeId = 3;

  @override
  BillTransaction read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BillTransaction(
      id: fields[0] as String,
      items: (fields[1] as List).cast<ServiceItem>(),
      totalAmount: fields[2] as double,
      payment: fields[3] as Payment,
      createdAt: fields[4] as DateTime,
      createdByUserId: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, BillTransaction obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.items)
      ..writeByte(2)
      ..write(obj.totalAmount)
      ..writeByte(3)
      ..write(obj.payment)
      ..writeByte(4)
      ..write(obj.createdAt)
      ..writeByte(5)
      ..write(obj.createdByUserId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BillTransactionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
