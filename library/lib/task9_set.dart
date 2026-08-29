// Task 9: Set - Only unique values (no duplicates)

void task9() {
  print('=== Task 9: Set ===\n');

  // Create a set of genres
  Set<String> genres = {'Fiction', 'Science Fiction', 'Mystery'};

  // Add genres
  genres.add('Fantasy');
  genres.add('Fiction'); // duplicate - won't be added!

  print('Genres: $genres');
  print('Total: ${genres.length}'); // 4 not 5

  // Check if exists
  print('\nHas Mystery? ${genres.contains('Mystery')}');
  print('Has Romance? ${genres.contains('Romance')}');

  // Loop
  print('\nLoop:');
  for (String genre in genres) {
    print('  📚 $genre');
  }
}
