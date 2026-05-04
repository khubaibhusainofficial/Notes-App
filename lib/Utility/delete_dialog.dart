import 'package:flutter/material.dart';
import '../Hive_Database/Boxes.dart';

Future<void> deleteAllDialog(BuildContext context) {
  final myBoxData = Boxes.getData();
  if (myBoxData.isEmpty) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Alert"),
          content: Text("No notes are there"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: (Text("OK")),
            ),
          ],
        );
      },
    );
  } else {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Confirmation"),
          content: Text("Do you want to delete all notes?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: (Text("NO")),
            ),
            TextButton(
              onPressed: () {
                myBoxData.clear();
                Navigator.pop(context);
              },
              child: (Text("Yes")),
            ),
          ],
        );
      },
    );
  }
}
