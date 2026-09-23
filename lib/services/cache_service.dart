import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/post.dart';

/// Handles local caching of posts using SharedPreferences.
class CacheService {
  static const String _cacheKey = 'cached_posts';

  /// Saves a list of posts to SharedPreferences as a JSON string.
  Future<void> cachePosts(List<Post> posts) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = json.encode(
        posts.map((post) => post.toJson()).toList(),
      );
      await prefs.setString(_cacheKey, jsonString);
    } catch (e) {
      // Silently fail — caching is a best-effort operation
    }
  }

  /// Reads cached posts from SharedPreferences.
  /// Returns null if no cache exists or the cache is invalid.
  Future<List<Post>?> getCachedPosts() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_cacheKey);

      if (jsonString == null || jsonString.isEmpty) {
        return null;
      }

      final List<dynamic> jsonList = json.decode(jsonString);
      final posts = jsonList.map((json) => Post.fromJson(json)).toList();

      return posts.isEmpty ? null : posts;
    } catch (e) {
      // Invalid cache data — return null so the app shows an error
      return null;
    }
  }
}
