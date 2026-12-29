enum CalculatorOperator {
  add('+'),
  subtract('−'),
  multiply('×'),
  divide('÷');

  final String symbol;

  const CalculatorOperator(this.symbol);
}
