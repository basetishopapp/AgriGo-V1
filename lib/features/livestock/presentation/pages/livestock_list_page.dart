import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/livestock_provider.dart';
import '../../../../shared/widgets/app_card.dart';

class LivestockListPage extends ConsumerWidget {
  const LivestockListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final animalsAsync = ref.watch(livestockListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Livestock'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/livestock/add'),
          ),
        ],
      ),
      body: animalsAsync.when(
        data: (animals) => animals.isEmpty
            ? const Center(child: Text('No animals added yet.'))
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: animals.length,
                itemBuilder: (context, index) {
                  final animal = animals[index];
                  return AppCard(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.green.shade100,
                        child: Icon(Icons.pets, color: Colors.green.shade800),
                      ),
                      title: Text(animal.tagId, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${animal.breed} | ${animal.type}'),
                      trailing: Text('${animal.weight} kg'),
                      onTap: () {
                        // Navigate to detail
                      },
                    ),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
