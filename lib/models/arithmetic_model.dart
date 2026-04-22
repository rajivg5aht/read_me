class ArithmeticModel {
  final int first;
  final int second;

  ArithmeticModel({required this.first, required this.second});

  int add() => first + second;
  int sub() => first - second;
  int mul() => first * second;
}