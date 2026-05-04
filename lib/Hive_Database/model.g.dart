// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MyNotesModelAdapter extends TypeAdapter<MyNotesModel> {
  @override
  final int typeId = 0;

  @override
  MyNotesModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MyNotesModel(
      title: fields[0] as String,
      content: fields[1] as String,
      createdWhen: fields[2] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, MyNotesModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.content)
      ..writeByte(2)
      ..write(obj.createdWhen);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MyNotesModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
