// Task 5: Mixin - Adding extra features to a class

// Mixin: Searchable feature
mixin Searchable {
  String search(String query) {
    return 'Searching for "$query"... 🔍';
  }
}

// Mixin: Borrowable feature
mixin Borrowable {
  int maxBooks = 5;
  int borrowedCount = 0;

  bool canBorrow() {
    return borrowedCount < maxBooks;
  }

  void borrowBook(String title) {
    if (canBorrow()) {
      borrowedCount++;
      print('Borrowed "$title" (${borrowedCount}/$maxBooks) 📚');
    } else {
      print('Cannot borrow! Limit of $maxBooks reached.');
    }
  }
}

// LibraryMember uses both mixins
class LibraryMember with Searchable, Borrowable {
  String name;

  LibraryMember(this.name);

  void show() {
    print('Member: $name | Books borrowed: $borrowedCount');
  }
}

void task5() {
  print('=== Task 5: Mixin ===\n');

  LibraryMember member = LibraryMember('Alice');
  member.show();
  member.borrowBook('The Great Gatsby');
  member.borrowBook('1984');
  print(member.search('Dart programming'));
  member.show();
}
