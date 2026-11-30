import 'dart:math';

// Math functions: factorial, GCD, prime check, Fibonacci and
// a few helpers from dart:math, all on small sample numbers.
void main() {
  print('Factorial of 5: ${factorial(5)}');
  print('Factorial of 0: ${factorial(0)}');
  print('GCD of 48 and 18: ${gcd(48, 18)}');
  print('LCM of 12 and 18: ${lcm(12, 18)}');
  print('Is 17 prime: ${isPrime(17)}');
  print('Is 20 prime: ${isPrime(20)}');
  print('First 8 Fibonacci numbers: ${fibonacci(8)}');
  print('Square root of 144: ${sqrt(144)}');
  print('2 to the power 10: ${pow(2, 10)}');
  print('Larger of 7 and 42: ${max(7, 42)}');
  print('Smaller of 7 and 42: ${min(7, 42)}');
  print('Absolute value of -15: ${(-15).abs()}');
}

int factorial(int n) {
  if (n <= 1) return 1;
  return n * factorial(n - 1);
}

int gcd(int a, int b) {
  while (b != 0) {
    var temp = b;
    b = a % b;
    a = temp;
  }
  return a;
}

int lcm(int a, int b) => (a * b) ~/ gcd(a, b);

bool isPrime(int n) {
  if (n < 2) return false;
  for (var i = 2; i * i <= n; i++) {
    if (n % i == 0) return false;
  }
  return true;
}

List<int> fibonacci(int count) {
  var result = <int>[];
  var a = 0;
  var b = 1;
  for (var i = 0; i < count; i++) {
    result.add(a);
    var next = a + b;
    a = b;
    b = next;
  }
  return result;
}
