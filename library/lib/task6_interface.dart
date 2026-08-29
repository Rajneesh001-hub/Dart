// Task 6: Interface - Rules a class must follow

// Interface (abstract class = rules)
abstract class Readable {
  void open();
  void read();
}

// Book follows Readable rules
class Book implements Readable {
  String title;

  Book(this.title);

  @override
  void open() {
    print('Opening "$title"... ');
  }

  @override
  void read() {
    print('Reading "$title"... ');
  }
}

// Magazine follows Readable rules
class Magazine implements Readable {
  String title;

  Magazine(this.title);

  @override
  void open() {
    print('Flipping through "$title"... ');
  }

  @override
  void read() {
    print('Reading articles in "$title"... ');
  }
}

void task6() {
  print('=== Task 6: Interface ===\n');

  Book book = Book('The Great Gatsby');
  book.open();
  book.read();

  Magazine magazine = Magazine('National Geographic');
  magazine.open();
  magazine.read();
}
