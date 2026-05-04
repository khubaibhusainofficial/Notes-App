import 'package:flutter/material.dart';

class SaveButton extends StatelessWidget {
  final String title;
  final IconData myIcon;
  final VoidCallback function;

  const SaveButton({
    super.key,
    required this.title,
    required this.function,
    required this.myIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: ElevatedButton.icon(
        icon: Icon(myIcon),
        onPressed: function,
        style: ElevatedButton.styleFrom(
          textStyle: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          shadowColor: Colors.black,
          elevation: 13,
          iconAlignment: IconAlignment.start,
          iconSize: 20,
        ),
        label: Text("Save Now"),
      ),
    );
  }
}
