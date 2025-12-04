import 'package:app02/data/questions.dart';
import 'package:app02/models/quiz_question.dart';
import 'package:flutter/material.dart';

class AddQuestionPage extends StatefulWidget {
  const AddQuestionPage({super.key});

  @override
  State<AddQuestionPage> createState() => _AddQuestionPageState();
}

class _AddQuestionPageState extends State<AddQuestionPage> {
  // وحدات تحكم للوصول إلى النصوص داخل حقول الإدخال
  final _questionController = TextEditingController();
  final _correctAnswerController = TextEditingController();
  final _wrongAnswer1Controller = TextEditingController();
  final _wrongAnswer2Controller = TextEditingController();
  final _wrongAnswer3Controller = TextEditingController();

  @override
  void dispose() {
    // التخلص من وحدات التحكم عند إغلاق الصفحة لتجنب تسرب الذاكرة
    _questionController.dispose();
    _correctAnswerController.dispose();
    _wrongAnswer1Controller.dispose();
    _wrongAnswer2Controller.dispose();
    _wrongAnswer3Controller.dispose();
    super.dispose();
  }
void _addQuestion() {
    final questionText = _questionController.text;
    final correctAnswer = _correctAnswerController.text;
    final wrongAnswer1 = _wrongAnswer1Controller.text;
    final wrongAnswer2 = _wrongAnswer2Controller.text;
    final wrongAnswer3 = _wrongAnswer3Controller.text;

    if (questionText.isEmpty ||
        correctAnswer.isEmpty ||
        wrongAnswer1.isEmpty ||
        wrongAnswer2.isEmpty ||
        wrongAnswer3.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء ملء جميع الحقول')),
      );
      return;
    }

    final newQuestion = QuizQuestion(
      questionText,
      [correctAnswer, wrongAnswer1, wrongAnswer2, wrongAnswer3],
    );

    setState(() {
      questions.add(newQuestion);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تمت إضافة السؤال بنجاح!')),
    );

    // العودة إلى الصفحة الرئيسية بعد الإضافة
    Navigator.of(context).pop();
  }

  void _deleteAllQuestions() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: const Text('هل أنت متأكد من  حذف جميع الأسئلة؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              setState(() => questions.clear());
              Navigator.of(ctx).pop();
            },
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إضافة سؤال جديد'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              // حقل إدخال السؤال
              TextField(
                controller: _questionController,
                decoration: const InputDecoration(
                  labelText: 'اكتب السؤال هنا',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),
              // حقل إدخال الإجابة الصحيحة
              TextField(
                controller: _correctAnswerController,
                decoration: const InputDecoration(
                  labelText: 'الإجابة الصحيحة',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.check_circle, color: Colors.green),
                ),
              ),
              const SizedBox(height: 20),
              // حقل إدخال إجابة خاطئة 1
              TextField(
                controller: _wrongAnswer1Controller,
                decoration: const InputDecoration(
                  labelText: 'إجابة خاطئة 1',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.cancel, color: Colors.red),
                ),
              ),
              const SizedBox(height: 20),
              // حقل إدخال إجابة خاطئة 2
              TextField(
                controller: _wrongAnswer2Controller,
                decoration: const InputDecoration(
                  labelText: 'إجابة خاطئة 2',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.cancel, color: Colors.red),
                ),
              ),
              const SizedBox(height: 20),
              // حقل إدخال إجابة خاطئة 3
              TextField(
                controller: _wrongAnswer3Controller,
                decoration: const InputDecoration(
                  labelText: 'إجابة خاطئة 3',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.cancel, color: Colors.red),
                ),
              ),

              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _addQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text('إضافة السؤال', style: TextStyle(color: Colors.white)),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _deleteAllQuestions,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text('حذف كل الأسئلة', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}