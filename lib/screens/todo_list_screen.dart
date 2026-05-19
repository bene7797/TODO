import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:i12_into_012/models/todo.dart';
import 'package:i12_into_012/providers/app_state_provider.dart';

class TodoScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends ConsumerState<TodoScreen> {
  late final appState = ref.watch(appStateProvider);
  late final List<Todo> todos = appState.todos;

  @override
  build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: todos
            .map((todo) => ListTile(title: Text(todo.text)))
            .toList(),
      ),
    );
  }
}
