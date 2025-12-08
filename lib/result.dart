import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'data/questions.dart';
import 'summary.dart';

class Result extends StatelessWidget {
  const Result(
    this.selectedAnswers,
    this.restart,
    this.goToHome, 
    {
       super.key
    }
  );

  final List<String> selectedAnswers;
  final void Function() restart;
  final void Function() goToHome;

  List<Map<String, Object>> get _summaryData {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < selectedAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer': selectedAnswers[i],
      });
    }
    return summary;
  }
  

  @override
  Widget build(BuildContext context) {
    int numOfCorrectAnswers = _summaryData
        .where((element) => element['user_answer'] == element['correct_answer'])
        .length;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 2, 53, 99),
              Color.fromARGB(255, 8, 109, 194),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'You answered $numOfCorrectAnswers out of ${questions.length} questions correctly!',
                style: GoogleFonts.lato(
                  color: const Color.fromARGB(255, 250, 205, 254),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              Summary(_summaryData),
              const SizedBox(height: 30),
              TextButton.icon(
                onPressed: restart,
                icon: const Icon(
                  Icons.restart_alt_outlined,
                  color: Color.fromARGB(255, 250, 205, 254),
                ),
                label: const Text(
                  'Restart Quiz!',
                  style: TextStyle(
                    color: Color.fromARGB(255, 250, 205, 254),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextButton.icon(
                onPressed: goToHome,
                icon: const Icon(
                  Icons.home,
                  color: Color.fromARGB(255, 250, 205, 254),
                ),
                label: const Text(
                  'Go to Home Page',
                  style: TextStyle(
                    color: Color.fromARGB(255, 250, 205, 254),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
          