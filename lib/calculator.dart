import 'package:flutter/material.dart';

class calculatorpage extends StatefulWidget {
  const calculatorpage({super.key});

  @override
  State<calculatorpage> createState() => _calculatorpageState();
}

class _calculatorpageState extends State<calculatorpage> {
  String input = '';
  String result = '';
  String operator = '';
  double num1 = 0;
  double num2 = 0;
  String expression = '';
  void buttonpressed(String value) {
    setState(() {
      if (value == 'c') {
        input = '';
        result = '';
        num1 = 0;
        num2 = 0;
        operator = '';
        result = '';
        expression = '';
      } else if (value == '+' || value == '-' || value == '÷' || value == '*') {
        operator = value;
        num1 = double.tryParse(input) ?? 0;
        expression = input + operator;
        input = '';
      } else if (value == '=') {
        num2 = double.tryParse(input) ?? 0;
        if (operator == '+') {
          result = (num1 + num2).toString();
        } else if (operator == '-') {
          result = (num1 - num2).toString();
        } else if (operator == '÷') {
          result = num2 != 0 ? (num1 / num2).toString() : 'error';
        } else if (operator == '*') {
          result = (num1 * num2).toString();
        }
        expression = expression + input;
        input = result;
      } else {
        input += value;
        //   expression+=value;
      }
    });
  }

  Widget buttons(String text, {Color color1 = Colors.white}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color1,
        foregroundColor: Colors.white,
      ),
      onPressed: () => buttonpressed(text),
      child: Center(child: Text(text, style: TextStyle(fontSize: 40))),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.menu, color: Colors.amber),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Align(
          //   alignment: Alignment.bottomRight,
          //   child: Text(expression, style: TextStyle(color: Colors.grey)),
          // ),
          SizedBox(
            // height: 100,
            child: Align(
              alignment: Alignment.bottomRight,
              child: Column(
                children: [
                  Text(
                    result.isNotEmpty ? expression : '',
                    style: const TextStyle(color: Colors.grey, fontSize: 15),
                  ),

                  Text(
                    result.isNotEmpty
                        ? result
                        : (input.isEmpty ? expression : expression + input),
                    style: const TextStyle(color: Colors.white, fontSize: 50),
                  ),
                ],
              ),
            ),
          ),

          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            children: [
              buttons("c", color1: Colors.grey),
              buttons("+", color1: Colors.grey),
              buttons("÷", color1: Colors.grey),
              buttons("÷", color1: Colors.orange),
              buttons("7", color1: const Color.fromARGB(255, 58, 54, 54)),
              buttons("8", color1: const Color.fromARGB(255, 58, 54, 54)),
              buttons("9", color1: const Color.fromARGB(255, 58, 54, 54)),
              buttons("x", color1: Colors.orange),
              buttons("4", color1: const Color.fromARGB(255, 58, 54, 54)),
              buttons("5", color1: const Color.fromARGB(255, 58, 54, 54)),
              buttons("6", color1: const Color.fromARGB(255, 58, 54, 54)),
              buttons("*", color1: Colors.orange),
              buttons("1", color1: const Color.fromARGB(255, 58, 54, 54)),
              buttons("2", color1: const Color.fromARGB(255, 58, 54, 54)),
              buttons("3", color1: const Color.fromARGB(255, 58, 54, 54)),
              buttons("*", color1: Colors.orange),
              buttons("1", color1: const Color.fromARGB(255, 58, 54, 54)),
              buttons("2", color1: const Color.fromARGB(255, 58, 54, 54)),
              buttons("3", color1: const Color.fromARGB(255, 58, 54, 54)),
              buttons("=", color1: Colors.orange),
            ],
          ),
        ],
      ),
    );
  }
}
