import 'package:finan_master_app/shared/extensions/double_extension.dart';
import 'package:finan_master_app/shared/presentation/ui/components/dialog/calculator/enums/calculator_operator.dart';

class Calculator {
  static const int _maxDigits = 12;
  static const double _maxResult = 999999999999.99;

  /// Números e operadores intercalados, na ordem digitada. Ex.: ['200', '−', '10%'].
  List<String> _tokens;

  /// Indica que o próximo número digitado substitui o valor atual.
  bool _replaceOnInput = true;

  Calculator(double initialValue) : _tokens = [initialValue.removeTrailingZeros()];

  String get expression => _tokens.join(' ');

  /// Resultado arredondado em 2 casas decimais ou `null` quando a conta é inválida.
  double? get result {
    final double value = _evaluate();
    if (!value.isFinite || value.abs() > _maxResult) return null;

    // Os 15 dígitos significativos eliminam o ruído do ponto flutuante (ex.: 1.005 * 100 = 100.49999999999999).
    return double.parse((value * 100).toStringAsPrecision(15)).round() / 100;
  }

  void digit(int digit) {
    _prepareNumber();

    final String number = _tokens.last;
    if (number.endsWith('%') || number.replaceAll(RegExp(r'\D'), '').length >= _maxDigits) return;

    _tokens.last = number == '0' ? '$digit' : '$number$digit';
  }

  void decimalSeparator() {
    _prepareNumber();

    if (_tokens.last.contains(RegExp(r'[.%]'))) return;

    _tokens.last += '.';
  }

  void percent() {
    if (_isOperator(_tokens.last) || _tokens.last.endsWith('%')) return;

    _replaceOnInput = false;
    _tokens.last += '%';
  }

  void operator(CalculatorOperator operator) {
    _replaceOnInput = false;

    if (_isOperator(_tokens.last)) _tokens.removeLast();

    _tokens.add(operator.symbol);
  }

  void backspace() {
    _replaceOnInput = false;

    final String remaining = _tokens.last.substring(0, _tokens.last.length - 1);

    if (remaining.isNotEmpty && remaining != '-') {
      _tokens.last = remaining;
    } else if (_tokens.length > 1) {
      _tokens.removeLast();
    } else {
      clear();
    }
  }

  void clear() => _tokens = ['0'];

  void equals() {
    final double? value = result;
    if (value == null) return;

    _tokens = [value.removeTrailingZeros()];
    _replaceOnInput = true;
  }

  void _prepareNumber() {
    if (_replaceOnInput) clear();
    if (_isOperator(_tokens.last)) _tokens.add('0');

    _replaceOnInput = false;
  }

  bool _isOperator(String token) => CalculatorOperator.values.any((operator) => operator.symbol == token);

  double _evaluate() {
    final List<String> tokens = _isOperator(_tokens.last) ? _tokens.sublist(0, _tokens.length - 1) : _tokens;

    double total = 0;

    // Cada volta resolve um termo (números ligados por × e ÷) e o soma ao total.
    for (int i = 0; i < tokens.length; i++) {
      final bool subtract = i > 0 && tokens[i - 1] == CalculatorOperator.subtract.symbol;
      final bool isolated = i + 1 >= tokens.length || tokens[i + 1] == CalculatorOperator.add.symbol || tokens[i + 1] == CalculatorOperator.subtract.symbol;

      double term = _parse(tokens[i]);

      // Em somas e subtrações, a porcentagem incide sobre o que veio antes (200 − 10% = 180).
      if (i > 0 && isolated && tokens[i].endsWith('%')) term *= total;

      for (i++; i < tokens.length && (tokens[i] == CalculatorOperator.multiply.symbol || tokens[i] == CalculatorOperator.divide.symbol); i += 2) {
        final double number = _parse(tokens[i + 1]);
        term = tokens[i] == CalculatorOperator.multiply.symbol ? term * number : term / number;
      }

      total += subtract ? -term : term;
    }

    return total;
  }

  double _parse(String number) => number.endsWith('%') ? double.parse(number.substring(0, number.length - 1)) / 100 : double.parse(number);
}
