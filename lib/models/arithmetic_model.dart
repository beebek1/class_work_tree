class ArithmeticModel {
  final double first;
  final double second;

  ArithmeticModel({required this.first, required this.second});

  // add
  double add() => first + second;

  // sub
  double subtract() => first - second;

  // mul
  double multiply() => first * second;

  // div
  double? division() {
    if (second == 0) return null;
    return first / second;
  }

  double? calculate(String operator) {
    switch (operator) {
      case '+':
        return add();
      case '-':
        return subtract();
      case '*':
        return multiply();
      case '/':
        return division();

      default:
        null;
    }
    return null;
  }
}
