class AutomorphicModel {
  bool isAutomorphic(int number) {
    int square = number * number;
    return square.toString().endsWith(number.toString());
  }
}