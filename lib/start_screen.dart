import 'package:adv_basics/outlined_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
final Color color1=Colors.deepPurple;

class StartScreen extends StatelessWidget{
  const StartScreen(this.startQuiz,{super.key});
  final void Function() startQuiz;
  
  @override
  Widget build(BuildContext context) {
    return Stack(
            children: [
              Align(
                alignment: Alignment(0, -0.3),
                child: Image.asset(
                  "assets/quiz-logo.png",
                  width: 250,
                  color: const Color.fromARGB(150, 255, 255, 255),),
              ),
              Align(
                alignment: Alignment(0, 0.25),
                child: Text(
                  "Learn Flutter the fun way!",
                style: GoogleFonts.nunitoSans(
                  fontSize: 25,
                  color: Colors.white),
                  )
              ),
              Align(
                alignment: Alignment(0, 0.4),
                child: OutlinedButton1(
                  startQuiz,
                  Colors.white,
                  const Color.fromARGB(255, 110, 23, 164),
                  "Start Quiz",
                  15),
              )
              ],
          );
  }
}