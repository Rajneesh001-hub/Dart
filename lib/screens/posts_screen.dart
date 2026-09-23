import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/api_service.dart';
import '../services/cache_service.dart';
import '../widgets/post_card.dart';

/// Main screen that fetches and displays posts using FutureBuilder.
/// Allows explicit selection of Online (Live API) or Offline (Cache) fetch mode.
enum FetchMode { online, offline }

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  final ApiService _apiService = ApiService();
  final CacheService _cacheService = CacheService();

  // The future that FutureBuilder listens to
  late Future<_PostsResult> _postsFuture;
  FetchMode _fetchMode = FetchMode.online;

  @override
  void initState() {
    super.initState();
    _postsFuture = _loadPosts();
  }

  /// Loads posts: tries the API first, falls back to cache on failure.
  Future<_PostsResult> _loadPosts() async {
    if (_fetchMode == FetchMode.offline) {
      // Offline mode: strictly fetch from SharedPreferences
      final cachedPosts = await _cacheService.getCachedPosts();
      if (cachedPosts != null && cachedPosts.isNotEmpty) {
        return _PostsResult(posts: cachedPosts, isFromCache: true);
      }
      throw Exception('No cached data available. Try fetching online first.');
    }

    // Online mode: strictly fetch from API
    try {
      final posts = await _apiService.fetchPosts();
      // Cache the fresh data for offline use
      await _cacheService.cachePosts(posts);
      return _PostsResult(posts: posts, isFromCache: false);
    } catch (_) {
      throw Exception('Unable to load live posts. Please check your internet connection.');
    }
  }

  /// Refreshes the posts (called by pull-to-refresh and retry button).
  Future<void> _refreshPosts() async {
    setState(() {
      _postsFuture = _loadPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SegmentedButton<FetchMode>(
              segments: const [
                ButtonSegment(
                  value: FetchMode.online,
                  icon: Icon(Icons.cloud_download),
                  label: Text('Online'),
                ),
                ButtonSegment(
                  value: FetchMode.offline,
                  icon: Icon(Icons.save_alt),
                  label: Text('Offline'),
                ),
              ],
              selected: {_fetchMode},
              onSelectionChanged: (Set<FetchMode> newSelection) {
                setState(() {
                  _fetchMode = newSelection.first;
                  _postsFuture = _loadPosts();
                });
              },
            ),
          ),
        ),
      ),
      body: FutureBuilder<_PostsResult>(
        future: _postsFuture,
        builder: (context, snapshot) {
          // --- Loading State ---
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildLoadingState(theme);
          }

          // --- Error State ---
          if (snapshot.hasError) {
            return _buildErrorState(theme, colorScheme, snapshot.error);
          }

          // --- Success State ---
          if (snapshot.hasData) {
            final result = snapshot.data!;
            return _buildSuccessState(theme, colorScheme, result);
          }

          // Fallback (should not happen)
          return _buildEmptyState(theme, colorScheme);
        },
      ),
    );
  }

  /// Loading indicator with a message
  Widget _buildLoadingState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 20),
          Text(
            'Loading posts...',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  /// Error state with a message and retry button
  Widget _buildErrorState(
    ThemeData theme,
    ColorScheme colorScheme,
    Object? error,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: 64,
              color: colorScheme.error.withValues(alpha: 0.7),
            ),
            const SizedBox(height: 20),
            Text(
              'Something went wrong',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Unable to load posts. Please check your internet connection and try again.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _refreshPosts,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  /// Success state with posts list and optional cache banner
  Widget _buildSuccessState(
    ThemeData theme,
    ColorScheme colorScheme,
    _PostsResult result,
  ) {
    return RefreshIndicator(
      onRefresh: _refreshPosts,
      child: Column(
        children: [
          // Status banner showing data source
          _buildStatusBanner(theme, colorScheme, result.isFromCache),
          // Posts list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 24),
              itemCount: result.posts.length,
              itemBuilder: (context, index) {
                return PostCard(post: result.posts[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Banner at the top that shows whether data is live or cached
  Widget _buildStatusBanner(
    ThemeData theme,
    ColorScheme colorScheme,
    bool isFromCache,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: isFromCache
          ? colorScheme.tertiaryContainer.withValues(alpha: 0.5)
          : colorScheme.primaryContainer.withValues(alpha: 0.5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isFromCache ? Icons.cached_rounded : Icons.cloud_done_rounded,
            size: 16,
            color: isFromCache
                ? colorScheme.onTertiaryContainer
                : colorScheme.onPrimaryContainer,
          ),
          const SizedBox(width: 8),
          Text(
            isFromCache ? 'Showing cached data' : 'Live data',
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: isFromCache
                  ? colorScheme.onTertiaryContainer
                  : colorScheme.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }

  /// Empty state when there are no posts
  Widget _buildEmptyState(ThemeData theme, ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.inbox_rounded,
            size: 64,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No posts available',
            style: theme.textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// Internal class that holds the result of loading posts.
/// Tracks whether the data came from the API or the local cache.
class _PostsResult {
  final List<Post> posts;
  final bool isFromCache;

  const _PostsResult({required this.posts, required this.isFromCache});
}
