import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:intl/intl.dart';
import 'package:notes_app/Hive_Database/Boxes.dart';
import 'package:notes_app/Hive_Database/model.dart';
import 'package:notes_app/UI/ScreenUI/AddNotes/addNotesUI.dart';
import '../../../Utility/styling.dart';

class ShowNotes extends StatelessWidget {
 const ShowNotes({super.key});

  @override
  Widget build(BuildContext context) {
    final firstBox = Boxes.getData();
    return Scaffold(
      backgroundColor: Colors.black,
      body: ValueListenableBuilder(
        valueListenable: firstBox.listenable(),
        builder: (context, Box<MyNotesModel> box, _) {
          final items = firstBox.values.toList();
          return ListView.builder(
            itemCount: firstBox.length,
            itemBuilder: (context, index) {
              final myItems = items[index];
              return Padding(
                padding: const EdgeInsets.all(15.0),
                child: InkWell(
                  onTap: () {
                    editNotes(
                      myItems,
                      context,
                      myItems.title.toString(),
                      myItems.content.toString(),
                    );
                  },
                  child: Card(
                    color: Colors.purple,
                    elevation: 13,
                    shadowColor: Colors.white,
                    child: ListTile(
                      title: Text(
                        myItems.title,
                        style: TextStyle(
                          color: Styling.whiteColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            myItems.content,
                            maxLines: 5000,
                            style: TextStyle(color: Styling.whiteColor),
                          ),
                          SizedBox(height: 10),
                          Text(
                            DateFormat(
                              "dd MMMM yyyy, hh:mm:a'",
                            ).format(myItems.createdWhen),
                            style: TextStyle(color: Styling.whiteColor),
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        color: Colors.white,
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: Text("Confirmation"),
                                content: Text(
                                  "Do you want to delete this note?",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: (Text("NO")),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      myItems.delete();
                                      Navigator.pop(context);
                                    },
                                    child: (Text("Yes")),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
