
class Book {
  String title;
  String author;
  int pages;

  Book() : title = 'Unknown', author = 'Unknown', pages = 0;
}

void task1() {
  print('=== Task 1: Class ===\n');

  Book book1 = Book();
  book1.title = 'The Great Gatsby';
  book1.author = 'F. Scott Fitzgerald';
  book1.pages = 180;

  print('Title: ${book1.title}');
  print('Author: ${book1.author}');
  print('Pages: ${book1.pages}');
}