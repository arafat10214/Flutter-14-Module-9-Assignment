///----------------- Book Class --------------////////
class Book {
  String title;
  String author;
  double price;

  Book(this.title, this.author, this.price);

  double discountedPrice(double discountPercent) {
    return price - (price * discountPercent / 100);
  }

  void showDetails() {
    print("Title: $title");
    print("Author: $author");
    print("Price: $price");
  }
}

// ------------------- Employee Class  -------------------///////////
class Employee {
  String name;
  double salary;

  Employee(this.name, this.salary);
}

///------------ Class Manager-----------------/////////
class Manager extends Employee {
  String department;

  Manager(String name, double salary, this.department) : super(name, salary);

  void showInfo() {
    print("Manager Name: $name");
    print("Salary: $salary");
    print("Department: $department\n");
  }
}


//////////--------------- Class Developer---------------/////////////////
class Developer extends Employee {
  String programmingLanguage;

  Developer(String name, double salary, this.programmingLanguage)
      : super(name, salary);

  void showInfo() {
    print("Developer Name: $name");
    print("Salary: $salary");
    print("Programming Language: $programmingLanguage\n");
  }
}

// ------------------- APplience -------------------
abstract class Appliance {
  void turnOn();
  void turnOff();
}

/////--------------  Fan Class --------------------
class Fan extends Appliance {
  @override
  void turnOn() {
    print("Fan is now running");
  }

  @override
  void turnOff() {
    print("Fan is turned off");
  }
}

class Light extends Appliance {
  @override
  void turnOn() {
    print("Light is switched on");
  }

  @override
  void turnOff() {
    print("Light is switched off");
  }
}

// ------------------- Main Function -------------------
void main() {
 
  print("----  Book Class ----");
  Book book1 = Book("Flutter Guide", "John Smith", 500);
  Book book2 = Book("Dart Basics", "Alice Brown", 350);

  print("Book 1 Details:");
  book1.showDetails();
  print("Discounted Price (10%): ${book1.discountedPrice(10)}\n");

  print("Book 2 Details:");
  book2.showDetails();
  print("Discounted Price (15%): ${book2.discountedPrice(15)}\n");

  print("----Employee Inheritance ----");
  Manager manager = Manager("Rahim", 60000, "Sales");
  Developer developer = Developer("Karim", 55000, "Dart");

  manager.showInfo();
  developer.showInfo();

  print("---- Appliance Abstract Class ----");
  Fan fan = Fan();
  Light light = Light();

  fan.turnOn();
  // fan.turnOff();

  // light.turnOn();
  light.turnOff();
}
