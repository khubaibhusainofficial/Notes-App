import 'package:flutter/material.dart';
import 'package:notes_app/Hive_Database/Boxes.dart';
import 'package:notes_app/Hive_Database/model.dart';
import 'package:notes_app/Utility/saveButton.dart';
import 'package:notes_app/Utility/styling.dart';

final titleControl = TextEditingController();
final contentControl = TextEditingController();

class AddUI extends StatelessWidget {
  AddUI({super.key});

  @override
  Widget build(BuildContext context) {
    final myBox = Boxes.getData();
    final createdAT = DateTime.now();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Padding(
        padding: EdgeInsets.all(18),
        child: Column(
          children: [
            TextField(
              controller: titleControl,
              style: TextStyle(color: Styling.whiteColor),
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Styling.whiteColor),
                  borderRadius: BorderRadius.circular(20),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Styling.whiteColor),
                  borderRadius: BorderRadius.circular(20),
                ),
                prefixIcon: Icon(Icons.title),
                prefixIconColor: Colors.white,
                hintText: "Add Title",
                hintStyle: TextStyle(color: Styling.whiteColor),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: TextField(
                style: TextStyle(color: Styling.whiteColor),
                controller: contentControl,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Styling.whiteColor),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Styling.whiteColor),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  hintText: "Write note...",
                  hintStyle: TextStyle(color: Styling.whiteColor),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),
            SaveButton(
              title: "Save Now",
              myIcon: Icons.save,
              function: () {
                if (titleControl.text.isEmpty || contentControl.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "One or more field(s) is empty. Nothing Saved",
                      ),
                    ),
                  );
                } else {
                  final myData = MyNotesModel(
                    title: titleControl.text,
                    content: contentControl.text,
                    createdWhen: createdAT,
                  );

                  myBox.add(myData);
                  myData.save();

                  titleControl.clear();
                  contentControl.clear();

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Saved Successfully")),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> editNotes(
  MyNotesModel myModel,
  BuildContext context,
  String editTitle,
  String editContent
) async {
  titleControl.text = editTitle;
  contentControl.text = editContent;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        padding: EdgeInsets.only(
          left: 18,
          right: 18,
          top: 18,
          bottom: MediaQuery.of(context).viewInsets.bottom + 18,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleControl,
              style: TextStyle(color: Styling.whiteColor),
              decoration: InputDecoration(
                hintText: "Edit Title",
                hintStyle: TextStyle(color: Colors.white54),
              ),
            ),

            SizedBox(height: 15),

            TextField(
              controller: contentControl,
              maxLines: 5,
              style: TextStyle(color: Styling.whiteColor),
              decoration: InputDecoration(
                hintText: "Edit Content",
                hintStyle: TextStyle(color: Colors.white54),
              ),
            ),

            SizedBox(height: 15),

            SaveButton(
              title: "Update",
              myIcon: Icons.save,
              function: () {
                myModel.title = titleControl.text;
                myModel.content = contentControl.text;
                myModel.save();

                titleControl.clear();
                contentControl.clear();

                Navigator.pop(context);

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Updated Successfully")));
              },
            ),

            SizedBox(height: 10),
          ],
        ),
      );
    },
  );
}
