// Task 8: Map - Simplified using a Book class and list

class Book {
  String title;
  String author;
  String genre;
  String year;
  String? isbn;

  Book({required this.title, required this.author, required this.genre, required this.year, this.isbn});

  // Convert to a map for demonstration
  Map<String, String> toMap() {
    final map = {
      'title': title,
      'author': author,
      'genre': genre,
      'year': year,
    };
    if (isbn != null) {
      map['isbn'] = isbn!;
    }
    return map;
  }
}

void task8() {
  print('=== Task 8: Map Simplified ===\n');

  // Create a list of books (only one for demo)
  final books = [
    Book(title: 'The Great Gatsby', author: 'F. Scott Fitzgerald', genre: 'Fiction', year: '1925'),
  ];

  // Work with the first book's map representation
  var bookMap = books.first.toMap();

  // Access values
  print('Title: ${bookMap['title']}');
  print('Author: ${bookMap['author']}');
  print('Genre: ${bookMap['genre']}');

  // Add a new entry
  bookMap['isbn'] = '978-0743273565';
  print('\nAfter add: $bookMap');

  // Remove an entry
  bookMap.remove('genre');
  print('After remove: $bookMap');

  // Loop through the map
  print('\nLoop:');
  bookMap.forEach((key, value) => print('  $key → $value'));
}
