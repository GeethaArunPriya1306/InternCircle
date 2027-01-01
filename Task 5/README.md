# Quiz App (Task 5)

## Run it
Open the "task 5" folder in VS Code, open the Terminal, and run these one at a time:

    flutter create --project-name quiz_app --platforms=web .
    flutter run -d chrome -t main.dart

The first command is needed only once. It adds Flutter's own support folders
(including a sample lib folder you can ignore). `-t main.dart` runs this app.
Use the terminal command, not the F5 button.

## Screen flow (state machine)
answering -> answered -> answering (next question) ... -> finished -> restart

## Files
- main.dart: app start and screen switching
- quiz_controller.dart: states, score, next, restart
- question.dart / questions.dart: model and 10 questions
- quiz_screen.dart / results_screen.dart: the two screens
- theme.dart: colours and button style
