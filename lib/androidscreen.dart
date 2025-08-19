import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Android Calculator",

      // ✅ App-wide theme
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        colorScheme: const ColorScheme.dark(
          primary: Colors.orange,
          secondary: Colors.orange,
          surface: Color(0xFF2D2D2D),
          background: Colors.black,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white, fontSize: 28),
          bodyMedium: TextStyle(color: Colors.white, fontSize: 20),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(20),
          ),
        ),
      ),

      home: const AndroidCalculator(),
    );
  }
}

class AndroidCalculator extends StatefulWidget {
  const AndroidCalculator({super.key});

  @override
  State<AndroidCalculator> createState() => _AndroidCalculatorState();
}

class _AndroidCalculatorState extends State<AndroidCalculator> {
  String input = '';
  String result = '';
  String operator = '';
  double num1 = 0;
  double num2 = 0;

  void buttonPressed(String value) {
    setState(() {
      if (value == 'C') {
        input = '';
        result = '';
        num1 = 0;
        num2 = 0;
        operator = '';
      } else if (value == '+' || value == '-' || value == '÷' || value == '×') {
        operator = value;
        num1 = double.tryParse(input) ?? 0;
        input = '';
      } else if (value == '=') {
        num2 = double.tryParse(input) ?? 0;
        if (operator == '+') {
          result = (num1 + num2).toString();
        } else if (operator == '-') {
          result = (num1 - num2).toString();
        } else if (operator == '÷') {
          result = num2 != 0 ? (num1 / num2).toString() : 'Error';
        } else if (operator == '×') {
          result = (num1 * num2).toString();
        }
        input = result;
      } else {
        input += value;
      }
    });
  }

  Widget buildButton(String text, {Color? color, Color? textColor}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? Theme.of(context).colorScheme.surface,
        foregroundColor: textColor ?? Colors.black,
      ),
      onPressed: () => buttonPressed(text),
      child: Text(
        text,
        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Android Calculator"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Display
          Container(
            alignment: Alignment.bottomRight,
            padding: const EdgeInsets.all(20),
            child: Text(
              input,
              style: const TextStyle(color: Colors.black, fontSize: 48),
            ),
          ),

          const Divider(color: Colors.white54),

          // Buttons
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              children: [
                buildButton("C", color: Colors.grey, textColor: Colors.black),
                buildButton("÷", color: Colors.orange),
                buildButton("×", color: Colors.orange),
                buildButton("-", color: Colors.orange),
                buildButton("7"),
                buildButton("8"),
                buildButton("9"),
                buildButton("+", color: Colors.orange),
                buildButton("4"),
                buildButton("5"),
                buildButton("6"),
                buildButton("=", color: Colors.orange),
                buildButton("1"),
                buildButton("2"),
                buildButton("3"),
                buildButton("0"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
