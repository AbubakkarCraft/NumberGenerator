import 'package:material_ui/material_ui.dart';
import 'package:number_generator/models/number_game_logic.dart';
import 'package:number_generator/widgets/number_button.dart';
import 'package:number_generator/widgets/result_section.dart';

// Main screen of the Number Generator game.
class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() {
    return NumberGeneratorPageState();
  }
}

class NumberGeneratorPageState extends State<NumberGeneratorPage> {
  // Creates an object of the game model.
  NumberGameModel game = NumberGameModel();

  @override
  void initState() {
    super.initState();
    game.generateNumbers();
  }

  // Handles the player's selected number.
  void selectNumber(int number) {
    setState(() {
      game.checkAnswer(number);
    });
  }

  // Restarts the game.
  void playAgain() {
    setState(() {
      game.resetGame();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Number Generator'), centerTitle: true),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Displays the current round.
              Text(
                game.isGameOver
                    ? 'Game Over (10 / 10 rounds)'
                    : 'Round ${game.roundsPlayed + 1} of 10',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Pick the greatest number between the following two',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 24),

              // Displays two random number buttons.
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  NumberButton(
                    number: game.firstNumber,
                    onPressed: game.isGameOver
                        ? null
                        : () {
                            selectNumber(game.firstNumber);
                          },
                  ),

                  NumberButton(
                    number: game.secondNumber,
                    onPressed: game.isGameOver
                        ? null
                        : () {
                            selectNumber(game.secondNumber);
                          },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Displays feedback and the game scores.
              ResultSection(
                correctCount: game.correctCount,
                incorrectCount: game.incorrectCount,
                roundFeedback: game.roundFeedback,
                lastRoundWon: game.lastRoundWon,
                isGameOver: game.isGameOver,
                finalOutcomeLabel: game.isGameOver ? game.finalOutcome : '',
              ),

              const SizedBox(height: 20),

              // Shows the Play Again button after 10 rounds.
              if (game.isGameOver)
                ElevatedButton(
                  onPressed: playAgain,
                  child: const Text('Play Again'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
