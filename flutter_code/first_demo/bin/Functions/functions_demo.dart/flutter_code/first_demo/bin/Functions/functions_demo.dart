// functions_demo.dart - Dart functions: named parameters, optional
// parameters, arrow functions, higher-order functions and recursion.

int add(int a, int b) => a + b;

int multiply(int a, int b) {
  return a * b;
}

// Named parameters with defaults; the greeting changes with the name.
String greet({String name = 'Guest', String timeOfDay = 'day'}) {
  return 'Good $timeOfDay, $name!';
}

// Optional positional parameter: [suffix] may be omitted.
String shout(String word, [String suffix = '!']) {
  return word.toUpperCase() + suffix;
}

// A function that takes another function as an argument.
int applyTwice(int value, int Function(int) f) {
  return f(f(value));
}

int factorial(int n) {
  if (n <= 1) return 1;
  return n * factorial(n - 1);
}

void main() {
  print('add(3, 4) = ${add(3, 4)}');
  print('multiply(3, 4) = ${multiply(3, 4)}');
  print(greet());
  print(greet(name: 'Ali', timeOfDay: 'morning'));
  print(shout('hello'));
  print(shout('hello', '!!!'));

  // Anonymous function stored in a variable.
  var square = (int x) => x * x;
  print('square(6) = ${square(6)}');
  print('applyTwice(3, square) = ${applyTwice(3, square)}');

  print('factorial(5) = ${factorial(5)}');

  // map() with an arrow function.
  var numbers = [1, 2, 3, 4, 5];
  var doubled = numbers.map((n) => n * 2).toList();
  print('doubled: $doubled');
}
