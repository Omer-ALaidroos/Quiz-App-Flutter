
import 'package:flutter/material.dart';


import 'data/questions.dart';
import 'home.dart';
import 'question.dart';
import 'result.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers = [];
  Widget? activeScreen;

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = Result(selectedAnswers, restart, goToHome);
      });
    }

   
  }

  void restart() {
    setState(() {
      selectedAnswers = [];
      activeScreen = Question(chooseAnswer); // يبدأ الاختبار من جديد
    });
  }

  void goToHome() {
    setState(() {
      selectedAnswers = [];
      activeScreen = Home(switchScreen);
    });
  }

  @override
  void initState() {
    super.initState();
    activeScreen = Home(switchScreen);
  }

  void switchScreen() {
    setState(() {
      // إعادة تعيين الإجابات المختارة عند بدء اختبار جديد
      selectedAnswers = [];
      if (questions.isNotEmpty) {
        activeScreen = Question(chooseAnswer);
      } else {
        activeScreen = Home(switchScreen);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: activeScreen,
      );
  }
}
