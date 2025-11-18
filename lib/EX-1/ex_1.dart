import 'package:flutter/material.dart';

enum ListState { selected, notSelected }

class Ex1 extends StatefulWidget {
  const Ex1({super.key});

  @override
  State<Ex1> createState() => _Ex1State();
}

class _Ex1State extends State<Ex1> {
  ListState state = ListState.notSelected;
  String get text =>
      (state == ListState.selected) ? 'Selected' : 'Not Selected';
  Color get textcolor =>
      (state == ListState.selected) ? Colors.white : Colors.black;
  Color get backgroundColor =>
      (state == ListState.selected) ? Colors.blue[500]! : Colors.blue[50]!;

  void changeText() {
    setState(() {
      if (state == ListState.notSelected) {
        state = ListState.selected;
      } else {
        state = ListState.notSelected;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 400,
        height: 100,
        child: ElevatedButton(
          onPressed: changeText,
          style: ElevatedButton.styleFrom(backgroundColor: backgroundColor),
          child: Center(
            child: Text(text, style: TextStyle(color: textcolor)),
          ),
        ),
      ),
    );
  }
}
