import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final userProvider = StateNotifierProvider<UserNotifier, String>((ref) => UserNotifier());
class UserNotifier extends StateNotifier<String> { UserNotifier() : super('Agent 007'); void set(String name) => state = name; }

final router = GoRouter(initialLocation: '/shell/details/TargetAcquired', routes: [
  ShellRoute(builder: (context, state, child) => Scaffold(body: child), routes: [
    GoRoute(path: '/shell/details/:name', name: 'details', builder: (context, state) => DetailScreen(name: state.pathParameters['name']!)),
  ]),
]);

void main() {
  runApp(
    ProviderScope(
      child: MaterialApp.router(
        routerConfig: router,
      ),
    ),
  );
}

class DetailScreen extends ConsumerWidget {
  final String name; const DetailScreen({super.key, required this.name});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('${ref.watch(userProvider)}: $name'),
        ElevatedButton(
          onPressed: () => ref.read(userProvider.notifier).set('Supreme Ninja'),
          child: const Text('Activate Alias'),
        ),
      ],
    );
  }
}