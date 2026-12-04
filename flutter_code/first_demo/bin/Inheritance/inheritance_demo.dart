// Inheritance: a base Animal class with shared behaviour, and Dog and
// Cat subclasses that reuse it and override speak(). A list of Animal
// can hold any subclass — the right speak() runs for each one
// (polymorphism). `super` calls the parent constructor and methods.

class Animal {
  String name;

  Animal(this.name);

  void eat() {
    print('$name is eating.');
  }

  String speak() => '$name makes a sound.';
}

class Dog extends Animal {
  Dog(String name) : super(name);

  @override
  String speak() => '$name barks: Woof woof!';

  void fetch() {
    print('$name fetches the ball.');
  }
}

class Cat extends Animal {
  Cat(String name) : super(name);

  @override
  String speak() => '$name meows: Meow!';

  void scratch() {
    print('$name scratches the sofa.');
  }
}

void main() {
  var animals = <Animal>[Dog('Tommy'), Cat('Milo'), Dog('Bruno')];

  for (var animal in animals) {
    print(animal.speak());
    animal.eat();
  }

  // Subclass-only behaviour is available on the subclass type.
  var dog = Dog('Rex');
  dog.fetch();
  var cat = Cat('Luna');
  cat.scratch();
}
