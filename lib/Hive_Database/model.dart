import 'package:hive/hive.dart';
import 'package:intl/intl.dart';

part 'model.g.dart';

@HiveType(typeId: 0)
class MyNotesModel extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String content;

  @HiveField(2)
  DateTime createdWhen;

  MyNotesModel({
    required this.title,
    required this.content,
    required this.createdWhen
  });
}
