// operators_demo.dart - Dart operators: arithmetic, comparison,
// logical, assignment, type-test and null-aware operators.

void main() {
  var a = 17;
  var b = 5;

  // Arithmetic operators.
  print('a + b = ${a + b}');
  print('a - b = ${a - b}');
  print('a * b = ${a * b}');
  print('a / b = ${a / b}');
  print('a ~/ b = ${a ~/ b} (integer division)');
  print('a % b = ${a % b} (remainder)');
  print('-a = ${-a}');

  // Comparison operators.
  print('a > b: ${a > b}');
  print('a < b: ${a < b}');
  print('a == 17: ${a == 17}');
  print('a != b: ${a != b}');
  print('a >= 17: ${a >= 17}');
  print('a <= 5: ${a <= 5}');

  // Logical operators (values come from a function, so the analyzer
  // cannot prove them at compile time).
  var isAdult = checkAdult(20);
  var hasTicket = checkTicket(false);
  print('isAdult && hasTicket: ${isAdult && hasTicket}');
  print('isAdult || hasTicket: ${isAdult || hasTicket}');
  print('!isAdult: ${!isAdult}');

  // Assignment operators.
  var score = 10;
  score += 5;
  print('score after += 5: $score');
  score *= 2;
  print('score after *= 2: $score');
  score -= 4;
  print('score after -= 4: $score');
  score ~/= 2;
  print('score after ~/= 2: $score');
  score++;
  print('score after ++: $score');
  score--;
  print('score after --: $score');

  // Type-test operators.
  Object value = 'hello';
  print('value is String: ${value is String}');
  print('value is! int: ${value is! int}');

  // Null-aware operators (values come from a function, so the analyzer
  // cannot prove them null or non-null at compile time).
  String? nickname;
  print('nickname ?? "No nickname": ${nickname ?? "No nickname"}');
  nickname ??= 'Ali';
  print('nickname after ??=: $nickname');
  String? maybeName = pickName(true);
  print('maybeName?.length: ${maybeName?.length}');
  String? noName = pickName(false);
  print('noName?.length: ${noName?.length}');

  // Conditional (ternary) operator.
  var age = 20;
  print(age >= 18 ? 'Adult' : 'Minor');
}

// Helpers so the analyzer cannot prove the demo values at compile time.
bool checkAdult(int age) => age >= 18;

bool checkTicket(bool bought) => bought;

String? pickName(bool giveName) => giveName ? 'Sara' : null;
