import 'package:flutter/material.dart';
import 'package:notes_app/Hive_Database/model.dart';
import 'package:notes_app/UI/ScreenUI/AddNotes/addNotesView.dart';
import '../../Utility/delete_dialog.dart';
import '../ScreenUI/ShowNotes/showNotes.dart';

class SimpleTabs extends StatelessWidget {
  const SimpleTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              deleteAllDialog(context);
            },
            icon: Icon(Icons.delete_sweep),
          ),
          title: Text("Notes App"),
          backgroundColor: Colors.purpleAccent,
          foregroundColor: Colors.white,
          elevation: 14,
          shadowColor: Colors.grey,
          bottom: TabBar(
            dividerColor: Colors.transparent,
            labelStyle: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              decorationStyle: TextDecorationStyle.dashed,
            ),
            unselectedLabelColor: Colors.grey,
            labelColor: Colors.white,
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorWeight: 7,
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.note), text: "View Notes"),
              Tab(icon: Icon(Icons.edit), text: "Make a Note"),
            ],
          ),
        ),
        body: TabBarView(children: [ShowNotes(), AddingNotes()]),
      ),
    );
  }
}
