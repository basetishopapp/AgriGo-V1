import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../controllers/crop_controller.dart';
import 'package:intl/intl.dart';

class CropListPage extends ConsumerWidget {
  const CropListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cropsAsync = ref.watch(cropControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Crop Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.pushNamed('add-crop'),
          ),
        ],
      ),
      body: cropsAsync.when(
        data: (list) => list.isEmpty
            ? const Center(child: Text('No crops found.'))
            : ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final crop = list[index];
                  return ListTile(
                    leading: const Icon(Icons.grass),
                    title: Text('${crop.name} (${crop.variety})'),
                    subtitle: Text('Location: ${crop.fieldLocation}'),
                    trailing: Text(crop.status),
                    onTap: () {
                      // TODO: Details
                    },
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
