// Mixins: reusable chunks of behaviour shared with `with`, without
// inheritance. A class can mix in several abilities at once — a Duck
// can both fly and swim, a Penguin can only swim, an Eagle can only
// fly. Mixins cannot be instantiated on their own.

mixin Flyable {
  void fly() {
    print('$runtimeType is flying high in the sky.');
  }
}

mixin Swimmable {
  void swim() {
    print('$runtimeType is swimming in the water.');
  }
}

class Duck with Flyable, Swimmable {
  String name;
  Duck(this.name);

  @override
  String toString() => 'Duck $name';
}

class Penguin with Swimmable {
  String name;
  Penguin(this.name);

  @override
  String toString() => 'Penguin $name';
}

class Eagle with Flyable {
  String name;
  Eagle(this.name);

  @override
  String toString() => 'Eagle $name';
}

void main() {
  var duck = Duck('Daffy');
  duck.fly();
  duck.swim();

  var penguin = Penguin('Pingu');
  penguin.swim();
  // penguin.fly(); // would not compile: Penguin has no Flyable mixin.

  var eagle = Eagle('Baldy');
  eagle.fly();

  print('A duck uses both mixins, a penguin only Swimmable, an eagle only Flyable.');
}
