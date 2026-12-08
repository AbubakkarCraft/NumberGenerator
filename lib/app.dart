import 'package:material_ui/material_ui.dart';
import 'package:number_generator/pages/number_generator_page.dart';

// Root widget of the application.
class NumberGeneratorApp extends StatelessWidget {
  const NumberGeneratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number Generator',
      debugShowCheckedModeBanner: false,

      // Sets the main page of the application.
      home: NumberGeneratorPage(),
    );
  }
}
