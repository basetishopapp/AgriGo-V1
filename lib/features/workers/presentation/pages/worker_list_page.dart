import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/worker.dart';
import '../providers/worker_providers.dart';

class WorkerListPage extends ConsumerStatefulWidget {
  const WorkerListPage({super.key});

  @override
  ConsumerState<WorkerListPage> createState() => _WorkerListPageState();
}

class _WorkerListPageState extends ConsumerState<WorkerListPage> {
  String _search = '';
  bool _showActiveOnly = false;

  @override
  Widget build(BuildContext context) {
    final workersAsync = ref.watch(workersStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Workers'),
        actions: [
          IconButton(
            icon: Icon(
              _showActiveOnly ? Icons.toggle_on : Icons.toggle_off,
            ),
            onPressed: () {
              setState(() {
                _showActiveOnly = !_showActiveOnly;
              });
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pushNamed('add-worker');
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search workers...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _search = value;
                });
              },
            ),
          ),
          Expanded(
            child: workersAsync.when(
              data: (workers) {
                final filtered = workers.where((worker) {
                  final matchesSearch = worker.fullName.toLowerCase().contains(
                        _search.toLowerCase(),
                      );

                  final matchesStatus = !_showActiveOnly || worker.isActive;

                  return matchesSearch && matchesStatus;
                }).toList();

                if (filtered.isEmpty) {
                  return const Center(
                    child: Text(
                      'No workers found',
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final worker = filtered[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            worker.fullName.isNotEmpty
                                ? worker.fullName[0].toUpperCase()
                                : '?',
                          ),
                        ),
                        title: Text(
                          worker.fullName,
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              worker.role,
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              worker.phoneNumber.isEmpty
                                  ? 'No phone'
                                  : worker.phoneNumber,
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              'Daily: R${worker.dailyWage.toStringAsFixed(2)}',
                            ),
                            Text(
                              'Monthly: R${worker.monthlyWage.toStringAsFixed(2)}',
                            ),
                            Text(
                              worker.isActive ? 'Active' : 'Inactive',
                            ),
                          ],
                        ),
                        trailing: PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == 'edit') {
                              context.pushNamed(
                                'edit-worker',
                                extra: worker,
                              );
                            }

                            if (value == 'delete') {
                              _deleteWorker(
                                worker,
                              );
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                              value: 'edit',
                              child: Text(
                                'Edit',
                              ),
                            ),
                            PopupMenuItem(
                              value: 'delete',
                              child: Text(
                                'Delete',
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              error: (e, _) => Center(
                child: Text(
                  'Error: $e',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _deleteWorker(
    Worker worker,
  ) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Worker'),
        content: Text(
          'Remove ${worker.fullName}?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              'Cancel',
            ),
          ),
          TextButton(
            onPressed: () {
              ref
                  .read(
                    workerActionsProvider,
                  )
                  .deleteWorker(
                    worker.id,
                  );

              Navigator.pop(context);
            },
            child: const Text(
              'Delete',
            ),
          ),
        ],
      ),
    );
  }
}
