import 'package:flutter/material.dart';

// ignore: must_be_immutable
class OutlinedButton1 extends StatelessWidget {
  void Function() startQuiz;
  Color foregroundColor1;
  Color backgroundColor1;
  String text;
  double fontSize1;

  OutlinedButton1(
    this.startQuiz,
    this.foregroundColor1,
    this.backgroundColor1,
    this.text,
    this.fontSize1, {
    super.key,
  });

  @override
  Widget build(context) {
    return OutlinedButton.icon(
      icon: Icon(Icons.arrow_right_alt),
      onPressed: startQuiz,
      style: TextButton.styleFrom(
        backgroundColor: backgroundColor1,
        foregroundColor: foregroundColor1,
        textStyle: TextStyle(
          fontSize: fontSize1),
      ),
      label: Text(text),
    );
  }
}
