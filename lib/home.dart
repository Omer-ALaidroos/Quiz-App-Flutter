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
        iconTheme:const IconThemeData(
          color: Colors.white,
        ),
        title: const Text(
          'Quiz App',
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        
        ),
        ),
        backgroundColor: const Color.fromARGB(255, 2, 53, 99),
      ),
      drawer: Drawer(
        
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 2, 53, 99),
              ),
              child: Text(
                'القائمة',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.add),
              title: const Text("الأسئلة"),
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
              Color.fromARGB(255, 2, 53, 99),
              Color.fromARGB(255, 8, 109, 194),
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
                width: 200,
                height: 200,
             ),
              const SizedBox(height: 80),
              Text(
                'Learn Geographically',
                style: GoogleFonts.lato(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white),
                  foregroundColor: Colors.white,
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