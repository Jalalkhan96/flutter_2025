// Recursion examples: factorial and Fibonacci, both written recursively.
// factorial(n) = n * factorial(n - 1), factorial(0) = 1.
// fibonacci(n) = fibonacci(n - 1) + fibonacci(n - 2), with
// fibonacci(0) = 0 and fibonacci(1) = 1.

int factorial(int n) {
  if (n < 0) {
    throw ArgumentError('Factorial is not defined for negative numbers.');
  }
  if (n <= 1) {
    return 1;
  }
  return n * factorial(n - 1);
}

int fibonacci(int n) {
  if (n < 0) {
    throw ArgumentError('Fibonacci is not defined for negative numbers.');
  }
  if (n == 0) {
    return 0;
  }
  if (n == 1) {
    return 1;
  }
  return fibonacci(n - 1) + fibonacci(n - 2);
}

void main() {
  print('factorial(0) = ${factorial(0)}');
  print('factorial(5) = ${factorial(5)}');
  print('factorial(10) = ${factorial(10)}');
  print('fibonacci(0) = ${fibonacci(0)}');
  print('fibonacci(1) = ${fibonacci(1)}');
  print('fibonacci(10) = ${fibonacci(10)}');
  print('fibonacci(15) = ${fibonacci(15)}');
}
