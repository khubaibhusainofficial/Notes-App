import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:notes_app/Hive_Database/model.dart';
import 'UI/Tab_Bar/Tab_Bar.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(MyNotesModelAdapter());

  await Hive.openBox<MyNotesModel>('notes');
  print(Hive.isBoxOpen('notes'));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SimpleTabs());
  }
}
