// Binary search on a sorted list: finds the index of a value, or
// -1 when it is missing. Only works on a sorted list — the list
// below is sorted in ascending order.
void main() {
  var numbers = [3, 7, 12, 19, 25, 31, 42, 58, 63, 77];

  print('List: $numbers');
  print('Search 25: index ${binarySearch(numbers, 25)}');
  print('Search 3: index ${binarySearch(numbers, 3)}');
  print('Search 77: index ${binarySearch(numbers, 77)}');
  print('Search 20: index ${binarySearch(numbers, 20)}');
  print('Search 100: index ${binarySearch(numbers, 100)}');
}

int binarySearch(List<int> list, int target) {
  var low = 0;
  var high = list.length - 1;
  var comparisons = 0;

  while (low <= high) {
    var mid = (low + high) ~/ 2;
    comparisons++;
    if (list[mid] == target) {
      print('  Found $target after $comparisons comparisons');
      return mid;
    } else if (list[mid] < target) {
      low = mid + 1;
    } else {
      high = mid - 1;
    }
  }

  print('  $target not found after $comparisons comparisons');
  return -1;
}
