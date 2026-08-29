
class Book {
  String title;
  String author;
  int pages;

  // Default constructor
  Book.defaultBook() : title = 'Untitled', author = 'Anonymous', pages = 0;

  // Positional constructor
  Book(this.title, this.author, this.pages);

  // Named constructor - for e-books
  Book.eBook(this.title, this.author) : pages = 0; 

void task2() {
  print('=== Task 2: Constructors ===\n');

  Book book1 = Book.defaultBook();
  print('Book1: "${book1.title}" by ${book1.author} (${book1.pages} pages)');

  Book book2 = Book('1984', 'George Orwell', 328);
  print('Book2: "${book2.title}" by ${book2.author} (${book2.pages} pages)');

  Book book3 = Book.eBook('Atomic Habits', 'James Clear');
  print('Book3: "${book3.title}" by ${book3.author} (e-book, no pages)');
   }

}

