# API Posts Fetcher

A modern Flutter application demonstrating how to fetch data from a REST API (`JSONPlaceholder`), handle different UI states, and implement local caching for offline use.

## 🚀 Features

- **Fetch from API:** Uses the `http` package to securely fetch posts from JSONPlaceholder.
- **Offline Caching:** Uses `shared_preferences` to cache the latest successful API response locally.
- **FutureBuilder Integration:** Clean UI state management for `Loading`, `Success`, and `Error` states.
- **Online / Offline Toggle:** Explicit SegmentedButton toggle to switch between strictly fetching live data or strictly fetching cached data.
- **Pull-to-Refresh:** Simply pull down on the list to fetch the latest fresh data.
- **Modern UI:** Built with Material 3 styling, responsive cards, and dynamic theming (Teal seed color with support for Dark/Light mode).

---

## 🏗 Project Structure

The project follows a clean separation of concerns:

```text
lib/
├── main.dart                 # Application entry point & Theme configuration
├── models/
│   └── post.dart             # Data model and JSON parsing logic
├── services/
│   ├── api_service.dart      # Handles network requests (HTTP GET)
│   └── cache_service.dart    # Handles local caching (SharedPreferences)
├── screens/
│   └── posts_screen.dart     # Main UI Screen and state management
└── widgets/
    └── post_card.dart        # Reusable card widget for individual posts
```

---

## 🔄 How It Works (Workflow)

### 1. State Management (`posts_screen.dart`)
The `PostsScreen` uses a `FutureBuilder` to listen to an asynchronous data fetching function.
It provides an explicit `SegmentedButton` to control the **Fetch Mode**:

- **Online Mode:** 
  The app strictly hits the `https://jsonplaceholder.typicode.com/posts` API.
  If successful, the data is saved into local storage and displayed on the screen.
  If there is no internet, the app will throw an error and show a "Retry" button.

- **Offline Mode:**
  The app strictly reads from `SharedPreferences` without making any network requests.
  If cached data exists, it displays it immediately.
  If the cache is empty (e.g., first run without internet), it prompts the user to fetch online first.

### 2. Networking (`api_service.dart`)
The `ApiService` utilizes the `http` package. It makes a `GET` request and parses the raw JSON array into strongly-typed `Post` Dart objects.

### 3. Caching (`cache_service.dart`)
The `CacheService` takes a `List<Post>` and encodes it into a JSON string to be stored in the device's local key-value store using `shared_preferences`. When retrieving, it decodes the JSON string back into `Post` objects.

---

## 🛠 Getting Started

### Prerequisites
- Flutter SDK (3.x or higher)
- Dart SDK

### Installation & Running

1. **Get dependencies:**
   ```bash
   flutter pub get
   ```

2. **Run the app (Web/Chrome):**
   ```bash
   flutter run -d chrome
   ```

3. **Run the app (macOS / iOS / Android):**
   ```bash
   flutter run
   ```
   *(Note: Ensure you have Xcode installed for macOS/iOS or Android Studio installed for Android targets.)*
