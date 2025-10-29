import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget{

  final List<String> chosenAnswers;

  const ResultScreen(this.chosenAnswers,{super.key});

  @override
  Widget build(context) {
    return SizedBox(
      width: double.infinity, // yatay ortalayıp ekranı dolduruyor
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("You answered X out of Y questions correctly!"),
            SizedBox(height: 30,),
            Text("List of answers and questions..."),
            TextButton(
              onPressed: (){}, 
              child: Text("Restart Quiz"))
          ],
        ),
      ),
    );
  }

}