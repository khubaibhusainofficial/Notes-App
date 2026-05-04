import 'package:flutter/material.dart';
import 'package:notes_app/UI/ScreenUI/AddNotes/addNotesUI.dart';

class AddingNotes extends StatelessWidget {
  const AddingNotes({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 15, bottom: 33, left: 10, right: 10),
      child: Card(color: Colors.purple, child: AddUI()),
    );
  }
}
