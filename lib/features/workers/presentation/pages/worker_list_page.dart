import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class WorkerListPage extends ConsumerWidget {
  const WorkerListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Workers')),
      body: const Center(child: Text('Worker Management Coming Soon')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed('add-worker'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
