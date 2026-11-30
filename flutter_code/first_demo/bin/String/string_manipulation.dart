void main() {
  // String manipulation: reverse, palindrome check, vowel count,
  // title case and word count on one sample sentence.
  var sentence = 'Dart makes string work simple';

  // Reverse the whole string.
  var reversed = sentence.split('').reversed.join();
  print('Original: $sentence');
  print('Reversed: $reversed');

  // Palindrome check (ignoring case and spaces).
  var cleaned = sentence.toLowerCase().replaceAll(' ', '');
  var isPalindrome = cleaned == cleaned.split('').reversed.join();
  print('Is palindrome: $isPalindrome');
  print('madam is palindrome: ${isPalindromeWord('madam')}');

  // Count vowels and consonants.
  var vowels = 0;
  var consonants = 0;
  for (var ch in sentence.toLowerCase().split('')) {
    if ('aeiou'.contains(ch)) {
      vowels++;
    } else if (RegExp(r'[a-z]').hasMatch(ch)) {
      consonants++;
    }
  }
  print('Vowels: $vowels, Consonants: $consonants');

  // Title case: first letter of every word in upper case.
  var titleCase = sentence
      .split(' ')
      .map((word) => word[0].toUpperCase() + word.substring(1))
      .join(' ');
  print('Title case: $titleCase');

  // Word count and longest word.
  var words = sentence.split(' ');
  var longest = words.reduce((a, b) => a.length >= b.length ? a : b);
  print('Words: ${words.length}, Longest word: $longest');
}

bool isPalindromeWord(String word) {
  var lower = word.toLowerCase();
  return lower == lower.split('').reversed.join();
}
