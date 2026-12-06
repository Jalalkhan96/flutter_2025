// loops_demo.dart - Dart loops: for, for-in, while, do-while, plus
// break and continue.

void main() {
  // Classic for loop: sum of 1..5.
  var sum = 0;
  for (var i = 1; i <= 5; i++) {
    sum += i;
  }
  print('Sum of 1..5 = $sum');

  // for-in loop over a list.
  var fruits = ['apple', 'banana', 'cherry'];
  for (var fruit in fruits) {
    print('Fruit: $fruit');
  }

  // while loop: countdown.
  var count = 3;
  while (count > 0) {
    print('Countdown: $count');
    count--;
  }

  // do-while loop: runs at least once, even when the condition is false.
  var attempts = 0;
  do {
    attempts++;
    print('Attempt $attempts');
  } while (attempts < 2);

  // break: stop at the first number divisible by 7.
  for (var n = 10; n <= 30; n++) {
    if (n % 7 == 0) {
      print('First number divisible by 7: $n');
      break;
    }
  }

  // continue: skip even numbers.
  var odds = <int>[];
  for (var n = 1; n <= 10; n++) {
    if (n % 2 == 0) continue;
    odds.add(n);
  }
  print('Odd numbers 1..10: $odds');

  // Nested loops: a 3x3 multiplication table row.
  for (var row = 1; row <= 3; row++) {
    var line = '';
    for (var col = 1; col <= 3; col++) {
      line += '${row * col} ';
    }
    print(line.trim());
  }
}
