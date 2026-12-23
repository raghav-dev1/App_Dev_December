import 'package:material_ui/material_ui.dart';
import 'quiz_screens.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;

  const ResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {

    double percentage = (score / totalQuestions) * 100;

    String message;

    if (percentage >= 90) {
      message = 'Well done';
    } else if (percentage >= 70) {
      message = 'Good job';
    } else if (percentage >= 50) {
      message = 'You can do better';
    } else {
      message = 'Better luck next time';
    }

    return Scaffold(
      backgroundColor: Colors.black,

      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(25),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                Icon(
                  Icons.emoji_events_rounded,
                  color: Color(0xFF8B5CF6),
                  size: 90,
                ),

                SizedBox(height: 20),

                Text(
                  message,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  'Quiz Completed',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 18,
                  ),
                ),

                SizedBox(height: 35),

                Text(
                  '$score / $totalQuestions',
                  style: TextStyle(
                    color: Color(0xFF8B5CF6),
                    fontSize: 65,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  '${percentage.toStringAsFixed(0)}%',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 24,
                  ),
                ),

                SizedBox(height: 35),

                Container(
                  width: 350,
                  padding: EdgeInsets.all(25),

                  decoration: BoxDecoration(
                    color: Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceEvenly,

                    children: [

                      Column(
                        children: [
                          Text(
                            '$score',
                            style: TextStyle(
                              color: Colors.greenAccent,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            'Correct',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),

                      Column(
                        children: [
                          Text(
                            '${totalQuestions - score}',
                            style: TextStyle(
                              color: Colors.redAccent,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            'Incorrect',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 40),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const QuizScreen(),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF8B5CF6),
                    foregroundColor: Colors.white,

                    padding: EdgeInsets.symmetric(
                      horizontal: 60,
                      vertical: 20,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),

                  child: Text(
                    'Restart Quiz',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 15),

                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  child: Text(
                    'Back to Home',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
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
    