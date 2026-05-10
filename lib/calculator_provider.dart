import 'package:flutter/material.dart';

class CalculatorProvider extends ChangeNotifier {

  double? _num1;
  double? _num2;

  String _result = "0";
  String _operator = "";

  String get result => _result;

  void setInput(String value) {

    // Clear All
    if (value == "AC") {

      _result = "0";

      _num1 = null;
      _num2 = null;

      _operator = "";
    }

    // Operators
    else if (
    value == "+" ||
        value == "-" ||
        value == "*" ||
        value == "/" ||
        value == "%"
    ) {

      _num1 = double.parse(_result);

      _operator = value;

      _result = "0";
    }

    // Equal
    else if (value == "=") {

      _num2 = double.parse(_result);

      double finalResult = 0;

      if (_operator == "+") {
        finalResult = _num1! + _num2!;
      }

      else if (_operator == "-") {
        finalResult = _num1! - _num2!;
      }

      else if (_operator == "*") {
        finalResult = _num1! * _num2!;
      }

      else if (_operator == "/") {
        finalResult = _num1! / _num2!;
      }

      else if (_operator == "%") {
        finalResult = _num1! % _num2!;
      }

      // Remove decimal if whole number
      if (finalResult % 1 == 0) {
        _result = finalResult.toInt().toString();
      } else {
        _result = finalResult.toString();
      }
    }

    // Numbers
    else {

      if (_result == "0") {
        _result = value;
      } else {
        _result += value;
      }
    }

    notifyListeners();
  }

  void clearLastValue() {

    if (_result.length > 1) {

      _result = _result.substring(
        0,
        _result.length - 1,
      );

    } else {

      _result = "0";
    }

    notifyListeners();
  }
}