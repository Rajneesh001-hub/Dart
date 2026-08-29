// Task 4: Inheritance - Child class gets everything from parent

// Parent class (base)
class Book {
  String title;
  String author;

  Book(this.title, this.author);

  void showDetails() {
    print('📖 "$title" by $author');
  }

  void read() {
    print('Reading "$title"...');
  }
}

// Child class - Physical Book
class PhysicalBook extends Book {
  int pages;

  PhysicalBook(String title, String author, this.pages) : super(title, author);

  @override
  void showDetails() {
    print(' "$title" by $author ($pages pages)');
  }

  // New method only for PhysicalBook
  void checkWeight() {
    print('"$title" weighs about ${(pages * 0.01).toStringAsFixed(1)} kg');
  }
}

// Child class - E-Book
class EBook extends Book {
  String format;

  EBook(String title, String author, this.format) : super(title, author);

  @override
  void showDetails() {
    print('📱 "$title" by $author ($format format)');
  }

  // New method only for EBook
  void download() {
    print('Downloading "$title" in $format format... ⬇️');
  }
}

void task4() {
  print('=== Task 4: Inheritance ===\n');

  // Parent class
  Book book = Book('Unknown Book', 'Unknown Author');
  book.showDetails();
  book.read();

  // Child classes
  PhysicalBook physicalBook = PhysicalBook('The Hobbit', 'J.R.R. Tolkien', 310);
  physicalBook.showDetails();
  physicalBook.checkWeight();

  EBook ebook = EBook('Sapiens', 'Yuval Noah Harari', 'PDF');
  ebook.showDetails();
  ebook.download();
}
