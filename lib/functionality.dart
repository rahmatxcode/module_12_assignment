import 'package:math_expressions/math_expressions.dart';

class CalculatorLogic {
  String input = '';
  String output = '';

  void onButtonClick(String value) {
    // Clear
    if (value == 'AC' || value == 'C') {
      input = '';
      output = '';
      return;
    }

    // Backspace
    if (value == '⌫') {
      if (input.isNotEmpty) {
        input = input.substring(0, input.length - 1);
        output = '';
      }
      return;
    }

    // Evaluate
    if (value == '=') {
      try {
        if (input.isEmpty) return;
        // If input ends with an operator, remove it (make evaluation forgiving)
        while (input.isNotEmpty && '+-×÷'.contains(input[input.length - 1])) {
          input = input.substring(0, input.length - 1);
        }
        if (input.isEmpty) return;
        String finalInput = input.replaceAll('×', '*').replaceAll('÷', '/');
        Parser p = Parser();
        Expression exp = p.parse(finalInput);
        ContextModel cm = ContextModel();
        double result = exp.evaluate(EvaluationType.REAL, cm);
        // Trim trailing .0 for integers
        if (result == result.roundToDouble()) {
          output = result.toInt().toString();
        } else {
          output = result.toString();
        }
      } catch (e) {
        output = 'Error';
      }
      return;
    }

    // Find current (right-most) number
    int lastOp = -1;
    for (int i = input.length - 1; i >= 0; i--) {
      if ('+-×÷'.contains(input[i])) {
        lastOp = i;
        break;
      }
    }
    int numberStart = lastOp + 1;
    String currentNumber = numberStart < input.length
        ? input.substring(numberStart)
        : '';

    // Percent: convert current number to number/100
    if (value == '%') {
      if (currentNumber.isEmpty) return;
      try {
        double n = double.parse(currentNumber);
        double converted = n / 100.0;
        String rep = converted == converted.roundToDouble()
            ? converted.toInt().toString()
            : converted.toString();
        input = input.substring(0, numberStart) + rep;
        output = '';
      } catch (e) {
        // ignore parse errors
      }
      return;
    }

    // Toggle sign of current number
    if (value == '+/-') {
      if (currentNumber.isEmpty) {
        // start negative number
        input = input + '-';
        return;
      }
      if (currentNumber.startsWith('-')) {
        input = input.substring(0, numberStart) + currentNumber.substring(1);
      } else {
        input = input.substring(0, numberStart) + '-' + currentNumber;
      }
      output = '';
      return;
    }

    // Decimal point
    if (value == '.') {
      if (currentNumber.contains('.')) return;
      if (currentNumber.isEmpty) {
        input += '0.';
      } else {
        input += '.';
      }
      return;
    }

    // Operators
    if ('+-×÷'.contains(value)) {
      if (input.isEmpty) {
        if (value == '-') {
          input = '-';
        }
        return;
      }
      String last = input[input.length - 1];
      if ('+-×÷'.contains(last)) {
        // replace last operator
        input = input.substring(0, input.length - 1) + value;
      } else {
        input += value;
      }
      output = '';
      return;
    }

    // Digits
    if (RegExp(r'^[0-9]$').hasMatch(value)) {
      input += value;
      return;
    }

    // Fallback (append)
    input += value;
  }
}

