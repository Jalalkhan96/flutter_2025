// Classes and objects: a Student class with fields, a constructor,
// a method and a custom toString. Objects are created with `new`
// (optional in Dart) and each one keeps its own field values.

class Student {
  String name;
  int age;
  String course;

  Student(this.name, this.age, this.course);

  // Named constructor: a student with a default course.
  Student.withDefaultCourse(this.name, this.age) : course = 'BS Software Engineering';

  void introduce() {
    print("Hi, I'm $name, $age years old, studying $course.");
  }

  bool get isAdult => age >= 18;

  @override
  String toString() => 'Student(name: $name, age: $age, course: $course)';
}

void main() {
  var jalal = Student('Jalal', 22, 'BS Software Engineering');
  var sara = Student.withDefaultCourse('Sara', 17);

  jalal.introduce();
  sara.introduce();

  print(jalal);
  print('Is Jalal an adult? ${jalal.isAdult}');
  print('Is Sara an adult? ${sara.isAdult}');

  // Each object keeps its own state: changing one never affects the other.
  jalal.age = 23;
  print('After birthday: ${jalal.name} is now ${jalal.age}, Sara is still ${sara.age}.');
}
