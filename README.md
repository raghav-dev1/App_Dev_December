[README.md](https://github.com/user-attachments/files/36757324/README.md)
# Smart Quiz

A timed Flutter quiz by **Raghav Khandelwal** for the Week 01 App Development minor project. Answer 10 questions about Flutter, Dart and computing, then review your score and try again.

## Screenshots

| Start a round | Select an answer | Review your score |
| :---: | :---: | :---: |
| ![Smart Quiz welcome screen with Start Quiz button](screenshots/welcome.png) | ![Dart selected on question one with the countdown visible](screenshots/question.png) | ![Results showing eight correct answers and two incorrect answers](screenshots/results.png) |

## How to play

1. Choose **Start Quiz**. Each question has four options and a fresh 60-second countdown.
2. Tap an option to highlight it in purple. You can change your choice until you press **Next** or the timer expires.
3. The background changes colour for the last 10 seconds. When time expires, the app submits your current selection. An unanswered question earns zero points.
4. Choose **Finish** on question 10 to see your score, percentage, correct and incorrect totals, and a feedback message.
5. Choose **Restart Quiz** for a fresh attempt or **Back to Home** to return to the welcome screen.

## Run locally

Install [Flutter](https://docs.flutter.dev/get-started/install) with Dart 3.14.4 or a compatible later 3.x version, Git and Chrome. From a terminal, run the following commands.

```sh
git clone https://github.com/raghav-dev1/App_Dev_December.git
cd App_Dev_December/smart_quiz
flutter pub get
flutter run -d chrome
```

If you already have the repository, open the `smart_quiz` folder containing `pubspec.yaml` and run only the last two commands.

For a release build, run `flutter build web --release`. The generated site is in `build/web/`.

## How it works

The app uses Flutter, Dart and the `material_ui` package. It stores questions locally and needs no backend or sign-in.

| Source | Responsibility |
| --- | --- |
| [main.dart](lib/main.dart) | Builds the welcome screen and opens the quiz with Navigator. |
| [questions.dart](lib/data/questions.dart) | Stores each prompt, four options and the zero-based index of the correct answer. |
| [quiz_screens.dart](lib/screens/quiz_screens.dart) | Uses `setState` for selections and question changes, and `Timer.periodic` for the countdown. Awards one point per correct answer. |
| [result_screen.dart](lib/screens/result_screen.dart) | Calculates the percentage and incorrect count, displays feedback and handles navigation. |

To edit a question, update its entry in [questions.dart](lib/data/questions.dart). For example, if the second option is correct, set `'answer': 1` because Dart counts list positions from zero.
