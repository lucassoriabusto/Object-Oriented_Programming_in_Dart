class Animal{
  void makeSound(){
  }

}

class Dog extends Animal{
  @override
  void makeSound(){
    print("Woof!");
  }
}

class Cat extends Animal{
  @override
  void makeSound(){
    print("Meow!");
  }
}



void main() {
  List<Animal> pets = [Dog(), Cat()];

  for (var pet in pets) {
    print(pet.runtimeType);
    pet.makeSound();
    if (pet is Dog) {
      print("It's a dog");
    }
  }
}