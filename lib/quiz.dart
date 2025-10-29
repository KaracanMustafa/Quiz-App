import 'package:adv_basics/data/questions.dart';
import 'package:adv_basics/question_screen.dart';
import 'package:adv_basics/result_screen.dart';
import 'package:adv_basics/start_screen.dart';
import 'package:flutter/material.dart';
final Color color2=const Color.fromARGB(255, 110, 18, 126);
final Color color1= Colors.deepPurple;

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers=[];
  var activeScreen = "start-screen";

  /*@override
  void initState() {
    // activeScreen=StartScreen(switchScreen);
    super.initState();
  }*/

  void switchScreen() {
    setState(() {
      activeScreen = "questions-screen";
      // activeScreen = const QuestionsScreen();
    });
  }

  void chooseAnswer(String answer){
    selectedAnswers.add(answer);

    if(selectedAnswers.length==questions.length){
      setState(() {
        selectedAnswers=[];
        activeScreen="result-screen";
      });
    }
  }

  @override
  Widget build(context) {
    Widget screenWidget = StartScreen(switchScreen);

    if (activeScreen == "questions-screen") {
      screenWidget = QuestionsScreen(chooseAnswer);
    }

    if(activeScreen=="result-screen"){
      screenWidget = ResultScreen(selectedAnswers);
    }
    //3 activeScreen == "start-screen"
    //3 ? StartScreen(switchScreen)
    //3 : const QuestionsScreen();

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color1,color2],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight
              )
          ),
          child: screenWidget,
          // 2activeScreen == "start-screen"
          // 2? StartScreen(switchScreen) //true
          // 2: QuestionsScreen(),  //false
          // child: activeScreen
        ),
      ),
    );
  }
}
