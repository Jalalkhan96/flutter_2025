// Generics examples: a generic Box<T> that holds one value of any type,
// a generic swap<T> that swaps two positions in a list, and a generic
// firstOrNull<T> that returns the first element or null for an empty list.
// The same code works for int, String and any other type.

class Box<T> {
  T value;

  Box(this.value);

  @override
  String toString() => 'Box($value)';
}

void swap<T>(List<T> items, int i, int j) {
  var temp = items[i];
  items[i] = items[j];
  items[j] = temp;
}

T? firstOrNull<T>(List<T> items) {
  return items.isEmpty ? null : items.first;
}

void main() {
  // Box works with any type: int here, String there.
  var numberBox = Box<int>(42);
  var wordBox = Box<String>('hello');
  print('numberBox: $numberBox');
  print('wordBox: $wordBox');
  numberBox.value = 100;
  print('numberBox after update: $numberBox');

  // swap works on a list of any type.
  var numbers = [1, 2, 3, 4];
  swap(numbers, 0, 3);
  print('numbers after swap(0, 3): $numbers');
  var words = ['a', 'b', 'c'];
  swap(words, 0, 2);
  print('words after swap(0, 2): $words');

  // firstOrNull returns null instead of throwing on an empty list.
  print('first of [5, 6, 7]: ${firstOrNull([5, 6, 7])}');
  print('first of []: ${firstOrNull(<int>[])}');
}
