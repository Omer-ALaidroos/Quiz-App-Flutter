import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';


import 'info_app_page.dart';
import 'add_question_page.dart';
import 'data/questions.dart';

class Home extends StatelessWidget {
  const Home(this.switchScreen, {super.key});

  final void Function() switchScreen;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz App'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.deepPurpleAccent,
              ),
              child: Text(
                'القائمة',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.add),
              title: const Text('إضافة سؤال'),
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const AddQuestionPage(),
                ));
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('حول التطبيق'),
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const InfoAppPage(),
                ));
              },
            ),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.deepPurpleAccent,
              Colors.purpleAccent,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/quiz-logo.png',
                width: 300,
                color: Colors.white.withOpacity(0.65),
              ),
              const SizedBox(height: 80),
              Text(
                'Learn Flutter!',
                style: GoogleFonts.lato(
                  fontSize: 24,
                  color: Colors.white.withOpacity(0.65),
                ),
              ),
              const SizedBox(height: 40),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white.withOpacity(0.65),
                ),
                onPressed: () {
                  if (questions.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('لا توجد أسئلة، الرجاء إضافة سؤال أولاً.')),
                    );
                  } else {
                    switchScreen();
                  }
                },
                icon: const Icon(Icons.arrow_right_alt_outlined),
                label: const Text('Start Quiz'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}