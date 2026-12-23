import 'package:flutter/material.dart';
import 'data/questions.dart';
void main() {
  runApp(const SmartQuiz());
}

class SmartQuiz extends StatelessWidget {
  const SmartQuiz({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.bolt,
                color: Colors.amber,
                size:100,
              ),
              SizedBox(height: 20),
              Text(
                'Smart Quiz',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Quiz App For Submission',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
              Text(
                '10 questions in 10 minutes',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 25),
              ElevatedButton(
                onPressed: (){ 
                  debugPrint(questions[0]['question']);
                  debugPrint(questions[0]['options'].toString());
                  debugPrint(questions[0]['answer'].toString());
                  debugPrint(questions.length.toString());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.white12,
                  padding: EdgeInsets.symmetric(horizontal: 60, vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                  child: Text(
                    'Start Quiz',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                ),
            ],
          )
        )
      ),
    );
  }
}