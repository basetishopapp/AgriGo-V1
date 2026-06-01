import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TaskListPage extends ConsumerWidget {
  const TaskListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasks')),
      body: const Center(child: Text('Task Management Coming Soon')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed('add-task'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
