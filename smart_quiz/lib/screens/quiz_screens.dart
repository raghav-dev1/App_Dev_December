import 'package:material_ui/material_ui.dart';
import 'package:smart_quiz/data/questions.dart';

import 'dart:async';

import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int questionIndex = 0;
  int score = 0;
  int? selectedAnswer;
  int remainingTime = 60;
  Timer? timer;
  void startTimer() {
    timer?.cancel();
    remainingTime = 60;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTime > 0) {
        setState(() {
          remainingTime--;
        });
      } else {
        timer.cancel();
        nextQuestion(timeOut: true);
      }
    });
  }

  void selectAnswer(int index) {
    setState(() {
      selectedAnswer = index;
    });
  }
  void nextQuestion({bool timeOut = false}) {

  if (selectedAnswer == null && !timeOut) {
    return;
  }

  timer?.cancel();

  if (selectedAnswer == questions[questionIndex]['answer']) {
    score++;
  }

  if (questionIndex == questions.length - 1) {

    selectedAnswer = null;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          score: score,
          totalQuestions: questions.length,
        ),
      ),
    );

    return;
  }

  setState(() {
    questionIndex++;
    selectedAnswer = null;
    remainingTime = 60;
  });

  startTimer();
}

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: remainingTime <= 10 ? const Color.fromARGB(255, 242, 126, 126) : Colors.black,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(25),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children:[
                    Icon(
                      Icons.timer_outlined,
                      color: remainingTime <= 10 
                      ? Colors.redAccent
                      : Color(0xFF8B5CF6), 
      
                      size: 30,
                    ),
                    SizedBox(width: 10),
                    Text(
                      '$remainingTime seconds',
                      style: TextStyle(
                        color: remainingTime <=10
                        ? Colors.redAccent
                        :Color(0xFF8B5CF6),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Text(
                  'Question ${questionIndex + 1} of ${questions.length}',
                  style: TextStyle(
                    color: Color(0xFF8B5CF6),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 25),

                Text(
                  questions[questionIndex]['question'],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 35),

                for (
                  int i = 0;
                  i < questions[questionIndex]['options'].length;
                  i++
                )
                  Padding(
                    padding: EdgeInsets.only(bottom: 15),

                    child: SizedBox(
                      width: 350,

                      child: ElevatedButton(
                        onPressed: () {
                          selectAnswer(i);
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: selectedAnswer == i
                              ? Color(0xFF8B5CF6)
                              : Color(0xFF1E1E1E),

                          foregroundColor: Colors.white,

                          padding: EdgeInsets.symmetric(
                            vertical: 20,
                            horizontal: 15,
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),

                        child: Text(
                          questions[questionIndex]['options'][i],
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                  ),
                SizedBox(height: 25),
                ElevatedButton(
                  onPressed: selectedAnswer == null ? null : nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF8B5CF6),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey,
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 40),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    questionIndex == questions.length - 1 ? 'Finish' : 'Next',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
