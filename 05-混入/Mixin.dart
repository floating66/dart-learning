class Person {
  say() {
    print("say");
  }
}

mixin Eat {
  eat() {
    print("eat");
  }
}

mixin Walk {
  walk() {
    print("walk");
  }
}

mixin Code {
  code() {
    print("code");
  }
}

class Dog with Eat, Walk{
  @override
  void eat() {
    print("Dog eat");
  }
}
class Man extends Person with Eat, Walk, Code{}

void main() {
  var dog = Dog();
  dog.eat();
  dog.walk();

  var man = Man();
  man.eat();
  man.walk();
  man.code();
}