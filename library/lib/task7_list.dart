// Task 7: List - Store multiple items

void task7() {
  print('=== Task 7: List ===\n');

  // Create a list of book titles
  List<String> books = ['The Great Gatsby', '2011', 'Pride and Prejudice', 'Moby Dick'];

  // Print all books
  print('All books: $books');
  print('First book: ${books[0]}');
  print('Last book: ${books[3]}');
  print('Total books: ${books.length}');

  // Add a book
  books.add('The Hobbit');
  print('\nAfter add: $books');

  // Remove a book
  books.remove('1984');
  print('After remove: $books');

  // Loop through list
  print('\nLoop:');
  for (String book in books) {
    print('  📚 $book');
  }
}
