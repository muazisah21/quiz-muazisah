import 'package:flutter/foundation.dart';

class CalculatorProvider with ChangeNotifier {
  String _display = '0';
  List<String> _expression = [];

  final Map<String, String> operatorSymbols = {
    '+': '+',
    '-': '-',
    '*': '×',
    '/': '÷',
  };

  String get display => _display;

  void appendNumber(String number) {
    if (_expression.isEmpty || _expression.last == '+' || _expression.last == '-' || _expression.last == '×' || _expression.last == '÷') {
      _expression.add(number);
    } else {
      _expression[_expression.length - 1] += number;
    }
    _updateDisplay();
    notifyListeners();
  }

  void setOperator(String op) {
    if (_expression.isNotEmpty && !_isOperator(_expression.last)) {
      _expression.add(op);
      _updateDisplay();
      notifyListeners();
    }
  }

  void calculate() {
    if (_expression.length >= 3 && !_isOperator(_expression.last)) {
      double result = _evaluateExpression(_expression);
      _expression = [result.toString()];
      _display = result.toString();
      notifyListeners();
    }
  }

  void clear() {
    _display = '0';
    _expression.clear();
    notifyListeners();
  }

  void _updateDisplay() {
    _display = _expression.join(' ');
  }

  bool _isOperator(String s) {
    return s == '+' || s == '-' || s == '×' || s == '÷';
  }

  double _evaluateExpression(List<String> expr) {
    // Simple evaluation: handle multiplication and division first, then addition and subtraction
    List<String> tokens = List.from(expr);

    // First, handle multiplication and division
    int i = 1;
    while (i < tokens.length - 1) {
      if (tokens[i] == '×' || tokens[i] == '÷') {
        double left = double.parse(tokens[i - 1]);
        double right = double.parse(tokens[i + 1]);
        double result;
        if (tokens[i] == '×') {
          result = left * right;
        } else {
          result = left / right;
        }
        tokens[i - 1] = result.toString();
        tokens.removeAt(i);
        tokens.removeAt(i);
        // Don't increment i, as we've removed elements
      } else {
        i += 2;
      }
    }

    // Then, handle addition and subtraction
    double result = double.parse(tokens[0]);
    for (int j = 1; j < tokens.length; j += 2) {
      double right = double.parse(tokens[j + 1]);
      if (tokens[j] == '+') {
        result += right;
      } else {
        result -= right;
      }
    }
    return result;
  }
}
