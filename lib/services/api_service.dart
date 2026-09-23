import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

/// Handles all API communication with JSONPlaceholder.
class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration _timeout = Duration(seconds: 10);

  /// Fetches all posts from the API.
  /// Throws an exception if the request fails or times out.
  Future<List<Post>> fetchPosts() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/posts'))
          .timeout(_timeout);

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);

        if (jsonList.isEmpty) {
          throw Exception('No posts found');
        }

        return jsonList.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      // Re-throw so the caller can handle it
      throw Exception('Failed to load posts: $e');
    }
  }
}
