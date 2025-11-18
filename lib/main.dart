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
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String output = "0";
  String _output = "0";
  double num1 = 0;
  double num2 = 0;
  String operand = "";

  buttonPressed(String buttonText) {
    if (buttonText == "C") {
      _output = "0";
      num1 = 0;
      num2 = 0;
      operand = "";
    } 

    else if (buttonText == "⌫") {
      if (_output.length > 1) {
        _output = _output.substring(0, _output.length - 1);
      } else {
        _output = "0";
      }
    }

    else if (buttonText == "+" || buttonText == "-" || buttonText == "/" || buttonText == "x" || buttonText == "%") {
      num1 = double.parse(output);
      operand = buttonText;
      _output = "0";
    } 

    else if (buttonText == ".") {
      if (_output.contains(".")) {
        print("Already contains a decimal");
        return;
      } else {
        _output = _output + buttonText;
      }
    } 

    else if (buttonText == "=") {
      num2 = double.parse(output);

      if (operand == "+") {
        _output = (num1 + num2).toString();
      }
      if (operand == "-") {
        _output = (num1 - num2).toString();
      }
      if (operand == "x") {
        _output = (num1 * num2).toString();
      }
      if (operand == "/") {
        _output = (num1 / num2).toString();
      }
      if (operand == "%") {
        _output = (num1 % num2).toString();
      }

      num1 = 0;
      num2 = 0;
      operand = "";
    } 

    // normal numbers
    else {
      if (_output == "0") {
        _output = buttonText;
      } else {
        _output = _output + buttonText;
      }
    }

    setState(() {
      output = _output;
    });
  }

  Widget buildButton(String buttonText, Color buttonColor, Color textColor) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(22.0),
            backgroundColor: buttonColor,
          ),
          child: Text(
            buttonText,
            style: TextStyle(
              fontSize: 28.0,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          onPressed: () => buttonPressed(buttonText),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: <Widget>[
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                output,
                style: const TextStyle(
                  fontSize: 60.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          
          Row(
            children: [
              buildButton("C", Colors.grey, Colors.black),
              buildButton("⌫", Colors.grey, Colors.black), // زر الحذف
              buildButton("%", Colors.grey, Colors.black),
              buildButton("/", Colors.orange, Colors.white),
            ],
          ),

          Row(
            children: [
              buildButton("7", const Color(0xFF333333), Colors.white),
              buildButton("8", const Color(0xFF333333), Colors.white),
              buildButton("9", const Color(0xFF333333), Colors.white),
              buildButton("x", Colors.orange, Colors.white),
            ],
          ),

          Row(
            children: [
              buildButton("4", const Color(0xFF333333), Colors.white),
              buildButton("5", const Color(0xFF333333), Colors.white),
              buildButton("6", const Color(0xFF333333), Colors.white),
              buildButton("-", Colors.orange, Colors.white),
            ],
          ),

          Row(
            children: [
              buildButton("1", const Color(0xFF333333), Colors.white),
              buildButton("2", const Color(0xFF333333), Colors.white),
              buildButton("3", const Color(0xFF333333), Colors.white),
              buildButton("+", Colors.orange, Colors.white),
            ],
          ),

          Row(
            children: [
              buildButton("0", const Color(0xFF333333), Colors.white),
              buildButton("00", const Color(0xFF333333), Colors.white),
              buildButton(".", const Color(0xFF333333), Colors.white),
              buildButton("=", Colors.orange, Colors.white),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}