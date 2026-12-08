import 'dart:math';

// Handles the game logic and score management.
class NumberGameModel {
  int firstNumber = 0;
  int secondNumber = 0;

  int correctCount = 0;
  int incorrectCount = 0;
  int roundsPlayed = 0;

  String roundFeedback = '';
  bool? lastRoundWon;

  Random random = Random();

  // Generates two different random numbers between 1 and 100.
  void generateNumbers() {
    firstNumber = random.nextInt(100) + 1;
    secondNumber = random.nextInt(100) + 1;

    while (firstNumber == secondNumber) {
      secondNumber = random.nextInt(100) + 1;
    }
  }

  // Checks the selected number and updates the score.
  void checkAnswer(int selectedNumber) {
    if (roundsPlayed >= 10) {
      return;
    }

    int otherNumber;

    if (selectedNumber == firstNumber) {
      otherNumber = secondNumber;
    } else {
      otherNumber = firstNumber;
    }

    if (selectedNumber > otherNumber) {
      correctCount++;
      lastRoundWon = true;
      roundFeedback = 'Correct! $selectedNumber is greater than $otherNumber.';
    } else {
      incorrectCount++;
      lastRoundWon = false;
      roundFeedback =
          'Incorrect! $otherNumber is greater than $selectedNumber.';
    }

    roundsPlayed++;

    if (roundsPlayed < 10) {
      generateNumbers();
    }
  }

  // Checks whether all 10 rounds are completed.
  bool get isGameOver {
    return roundsPlayed >= 10;
  }

  // Determines the final game result.
  String get finalOutcome {
    if (correctCount > incorrectCount) {
      return 'You Won!';
    } else if (correctCount < incorrectCount) {
      return 'You Lost!';
    } else {
      return "It's a Draw!";
    }
  }

  // Resets the scores and starts a new game.
  void resetGame() {
    correctCount = 0;
    incorrectCount = 0;
    roundsPlayed = 0;
    roundFeedback = '';
    lastRoundWon = null;

    generateNumbers();
  }
}
