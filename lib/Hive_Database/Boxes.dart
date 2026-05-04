import 'package:hive/hive.dart';
import 'package:notes_app/Hive_Database/model.dart';

class Boxes {
  static Box<MyNotesModel> getData() => Hive.box<MyNotesModel>('notes');
}
