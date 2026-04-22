class ArmstrongModel {
  bool isArmstrong(int number) {
    int temp = number;
    int sum = 0;
    int digits = number.toString().length;
    while (temp > 0) {
      int remainder = temp % 10;
      int powerValue = 1;
      for (int i = 0; i < digits; i++) {
        powerValue *= remainder;
      }
      sum += powerValue;
      temp ~/= 10;
    }
    return sum == number;
  }
}