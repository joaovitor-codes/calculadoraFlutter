import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora Flutter',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
      ),
      home: const CalculadoraPage(),
    );
  }
}

class CalculadoraPage extends StatefulWidget {
  const CalculadoraPage({super.key});

  @override
  State<CalculadoraPage> createState() => _CalculadoraPageState();
}

class _CalculadoraPageState extends State<CalculadoraPage> {
  String _output = "0";
  String _currentNumber = "";
  double _num1 = 0;
  double _num2 = 0;
  String _operand = "";

  void _buttonPressed(String buttonText) {
    if (buttonText == "C") {
      _output = "0";
      _currentNumber = "";
      _num1 = 0;
      _num2 = 0;
      _operand = "";
    } else if (buttonText == "+" || buttonText == "-" || buttonText == "X" || buttonText == "/") {
      _num1 = double.parse(_output);
      _operand = buttonText;
      _currentNumber = "";
    } else if (buttonText == ".") {
      if (_currentNumber.contains(".")) {
        return;
      } else {
        _currentNumber = _currentNumber + buttonText;
      }
    } else if (buttonText == "=") {
      _num2 = double.parse(_output);

      if (_operand == "+") {
        _output = (_num1 + _num2).toString();
      }
      if (_operand == "-") {
        _output = (_num1 - _num2).toString();
      }
      if (_operand == "X") {
        _output = (_num1 * _num2).toString();
      }
      if (_operand == "/") {
        _output = (_num1 / _num2).toString();
      }

      _num1 = 0;
      _num2 = 0;
      _operand = "";
      _currentNumber = _output;
    } else {
      _currentNumber = _currentNumber + buttonText;
      _output = _currentNumber;
    }

    setState(() {
      // Remove .0 if it's an integer
      if (_output.contains(".") && double.parse(_output) == double.parse(_output).toInt()) {
        _output = double.parse(_output).toInt().toString();
      }
    });
  }

  Widget _buildButton(String buttonText, Color color) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.all(24.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () => _buttonPressed(buttonText),
          child: Text(
            buttonText,
            style: const TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora"),
        centerTitle: true,
      ),
      body: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12.0),
            child: Text(
              _output,
              style: const TextStyle(
                fontSize: 48.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Expanded(child: Divider()),
          Column(
            children: [
              Row(
                children: [
                  _buildButton("7", Colors.grey[850]!),
                  _buildButton("8", Colors.grey[850]!),
                  _buildButton("9", Colors.grey[850]!),
                  _buildButton("/", Colors.orange),
                ],
              ),
              Row(
                children: [
                  _buildButton("4", Colors.grey[850]!),
                  _buildButton("5", Colors.grey[850]!),
                  _buildButton("6", Colors.grey[850]!),
                  _buildButton("X", Colors.orange),
                ],
              ),
              Row(
                children: [
                  _buildButton("1", Colors.grey[850]!),
                  _buildButton("2", Colors.grey[850]!),
                  _buildButton("3", Colors.grey[850]!),
                  _buildButton("-", Colors.orange),
                ],
              ),
              Row(
                children: [
                  _buildButton(".", Colors.grey[850]!),
                  _buildButton("0", Colors.grey[850]!),
                  _buildButton("C", Colors.redAccent),
                  _buildButton("+", Colors.orange),
                ],
              ),
              Row(
                children: [
                  _buildButton("=", Colors.blueAccent),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
