// import 'dart:math';

// import 'package:flutter_test/flutter_test.dart';
// import 'package:number_generator/app.dart';
// import 'package:number_generator/logic/number_game_logic.dart';
// import 'package:number_generator/widgets/number_button.dart';

// void main() {
//   group('NumberGameLogic unit tests', () {
//     test('always generates two distinct numbers between 1 and 100', () {
//       final game = NumberGameLogic(random: Random(42));
//       for (int i = 0; i < 500; i++) {
//         game.generateNumbers();
//         expect(game.firstNumber, inInclusiveRange(1, 100));
//         expect(game.secondNumber, inInclusiveRange(1, 100));
//         expect(game.firstNumber, isNot(equals(game.secondNumber)));
//       }
//     });

//     test('completes after 10 rounds and determines win/loss/draw', () {
//       // Win scenario: 7 correct, 3 incorrect
//       final winGame = NumberGameLogic(random: Random(1));
//       for (int i = 0; i < 10; i++) {
//         final int greater = max(winGame.firstNumber, winGame.secondNumber);
//         final int smaller = min(winGame.firstNumber, winGame.secondNumber);
//         winGame.submitAnswer(i < 7 ? greater : smaller);
//       }
//       expect(winGame.isGameOver, isTrue);
//       expect(winGame.correctCount, 7);
//       expect(winGame.incorrectCount, 3);
//       expect(winGame.finalOutcomeLabel, 'You Won!');

//       // Loss scenario: 3 correct, 7 incorrect
//       final lossGame = NumberGameLogic(random: Random(2));
//       for (int i = 0; i < 10; i++) {
//         final int greater = max(lossGame.firstNumber, lossGame.secondNumber);
//         final int smaller = min(lossGame.firstNumber, lossGame.secondNumber);
//         lossGame.submitAnswer(i < 3 ? greater : smaller);
//       }
//       expect(lossGame.isGameOver, isTrue);
//       expect(lossGame.finalOutcomeLabel, 'You Lost!');

//       // Draw scenario: 5 correct, 5 incorrect
//       final drawGame = NumberGameLogic(random: Random(3));
//       for (int i = 0; i < 10; i++) {
//         final int greater = max(drawGame.firstNumber, drawGame.secondNumber);
//         final int smaller = min(drawGame.firstNumber, drawGame.secondNumber);
//         drawGame.submitAnswer(i < 5 ? greater : smaller);
//       }
//       expect(drawGame.isGameOver, isTrue);
//       expect(drawGame.finalOutcomeLabel, "It's a Draw!");
//     });
//   });

//   group('NumberGeneratorApp widget tests', () {
//     testWidgets('plays 10 rounds, shows You Won!, and resets on Play Again', (
//       WidgetTester tester,
//     ) async {
//       await tester.pumpWidget(const NumberGeneratorApp());

//       expect(find.text('Number Generator'), findsOneWidget);
//       expect(find.text('Round 1 of 10'), findsOneWidget);
//       expect(
//         find.text('Pick the greatest number between the following two'),
//         findsOneWidget,
//       );
//       expect(find.text('Correct : 0'), findsOneWidget);
//       expect(find.text('Incorrect : 0'), findsOneWidget);
//       expect(find.byType(NumberButton), findsNWidgets(2));

//       // Play 10 rounds always picking the greater number.
//       for (int round = 1; round <= 10; round++) {
//         final buttons = tester
//             .widgetList<NumberButton>(find.byType(NumberButton))
//             .toList();
//         final int first = buttons[0].number;
//         final int second = buttons[1].number;
//         expect(first, isNot(equals(second)));

//         final int greater = max(first, second);
//         await tester.tap(find.text('$greater'));
//         await tester.pump();
//       }

//       expect(find.text('Game Over (10 / 10 rounds)'), findsOneWidget);
//       expect(find.text('Correct : 10'), findsOneWidget);
//       expect(find.text('Incorrect : 0'), findsOneWidget);
//       expect(find.text('You Won!'), findsOneWidget);
//       expect(find.text('Play Again'), findsOneWidget);

//       // Tap Play Again and verify reset.
//       await tester.tap(find.text('Play Again'));
//       await tester.pump();

//       expect(find.text('Round 1 of 10'), findsOneWidget);
//       expect(find.text('Correct : 0'), findsOneWidget);
//       expect(find.text('Incorrect : 0'), findsOneWidget);
//       expect(find.text('You Won!'), findsNothing);
//       expect(find.text('Play Again'), findsNothing);
//     });

//     testWidgets('shows You Lost! when incorrect answers exceed correct ones', (
//       WidgetTester tester,
//     ) async {
//       await tester.pumpWidget(const NumberGeneratorApp());

//       for (int round = 1; round <= 10; round++) {
//         final buttons = tester
//             .widgetList<NumberButton>(find.byType(NumberButton))
//             .toList();
//         final int smaller = min(buttons[0].number, buttons[1].number);
//         await tester.tap(find.text('$smaller'));
//         await tester.pump();
//       }

//       expect(find.text('Correct : 0'), findsOneWidget);
//       expect(find.text('Incorrect : 10'), findsOneWidget);
//       expect(find.text('You Lost!'), findsOneWidget);
//     });
//   });
// }
