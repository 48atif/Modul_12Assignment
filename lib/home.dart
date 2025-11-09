import 'package:flutter/material.dart';
import 'calculator_button.dart';

class HomePage extends StatefulWidget {
  final Function toggleTheme;
  final bool isDark;

  const HomePage({Key? key, required this.toggleTheme, required this.isDark}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String input = '';
  String result = '';

  void buttonPressed(String value) {
    setState(() {
      if (value == 'AC') {
        input = '';
        result = '';
      } else if (value == '=') {
        try {
          result = _calculate(input);
        } catch (e) {
          result = 'Error';
        }
      } else {
        // prevent multiple operators in a row
        if (['+', '-', '×', '÷'].contains(value)) {
          if (input.isEmpty || ['+', '-', '×', '÷'].contains(input.characters.last)) {
            return;
          }
        }
        input += value;
      }
    });
  }

  String _calculate(String expr) {
  expr = expr.replaceAll('×', '*').replaceAll('÷', '/');

  try {
    final finalResult = _eval(expr);
    return finalResult.toString();
  } catch (_) {
    return 'Error';
  }
}


  double _eval(String expression) {
    // Simple arithmetic evaluator
    expression = expression.replaceAll(' ', '');
    try {
      return double.parse(expression);
    } catch (_) {}

    try {
      // Handle basic operations
      if (expression.contains('+')) {
        var parts = expression.split('+');
        return _eval(parts[0]) + _eval(parts[1]);
      } else if (expression.contains('-')) {
        var parts = expression.split('-');
        return _eval(parts[0]) - _eval(parts[1]);
      } else if (expression.contains('*')) {
        var parts = expression.split('*');
        return _eval(parts[0]) * _eval(parts[1]);
      } else if (expression.contains('/')) {
        var parts = expression.split('/');
        return _eval(parts[0]) / _eval(parts[1]);
      }
    } catch (_) {}
    return double.tryParse(expression) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Calculator'),
        actions: [
          IconButton(
            icon: Icon(widget.isDark ? Icons.dark_mode : Icons.light_mode),
            onPressed: () => widget.toggleTheme(),
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(input, style: const TextStyle(fontSize: 30)),
                  const SizedBox(height: 10),
                  Text(result, style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          Column(
            children: [
              buildButtonRow(['7', '8', '9', '÷']),
              buildButtonRow(['4', '5', '6', '×']),
              buildButtonRow(['1', '2', '3', '-']),
              buildButtonRow(['.', '0', 'AC', '+']),
              buildButtonRow(['=']),
            ],
          )
        ],
      ),
    );
  }

  Widget buildButtonRow(List<String> texts) {
    return Row(
      children: texts
          .map(
            (text) => CalculatorButton(
              text: text,
              color: ['+', '-', '×', '÷', '='].contains(text)
                  ? Colors.orange
                  : Colors.blueGrey,
              onPressed: buttonPressed,
            ),
          )
          .toList(),
    );
  }
}
