// Task 3: Methods - Functions inside a class

class Book {
  String title;
  String author;
  bool isAvailable;

  // Constructor
  Book(this.title, this.author) : isAvailable = true;

  // Method Borrow the book
  void borrow() {
    if (isAvailable) {
      isAvailable = false;
      print('"$title" has been borrowed 📖');
    } else {
      print('"$title" is already borrowed!');
    }
  }

  // Method Return the book
  void returnBook() {
    isAvailable = true;
    print('"$title" has been returned 📤');
  }

  // Method Show book info
  void showInfo() {
    String status = isAvailable ? 'Available ' : 'Borrowed';
    print('Book: "$title" by $author | Status: $status');
  }
}

void task3() {
  print('=== Task 3: Methods ===\n');

  Book book = Book('Pride and Prejudice', 'Jane Austen');
  book.showInfo();
  book.borrow();
  book.showInfo();
  book.returnBook();
  book.showInfo();
}
