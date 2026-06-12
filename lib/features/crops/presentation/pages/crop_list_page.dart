import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/crop_provider.dart';
import '../../domain/entities/crop.dart';

class CropListPage extends ConsumerStatefulWidget {
  const CropListPage({super.key});

  @override
  ConsumerState<CropListPage> createState() => _CropListPageState();
}

class _CropListPageState extends ConsumerState<CropListPage> {
  String _searchQuery = '';
  String _filterStatus = 'All';

  @override
  Widget build(BuildContext context) {
    final cropsAsync = ref.watch(cropsStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Crops',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: 'Search crops...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
            ),
          ),

          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: ['All', 'Growing', 'Harvested', 'Planted']
                  .map(
                    (status) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(status),
                        selected: _filterStatus == status,
                        selectedColor: const Color(0xFF10B981),
                        labelStyle: TextStyle(
                          color: _filterStatus == status
                              ? Colors.white
                              : Colors.black87,
                        ),
                        onSelected: (_) {
                          setState(() {
                            _filterStatus = status;
                          });
                        },
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),

          const SizedBox(height: 8),

          Expanded(
            child: cropsAsync.when(
              data: (crops) {
                final filtered = crops.where((crop) {
                  final matchesSearch =
                      crop.cropType.toLowerCase().contains(_searchQuery) ||
                          crop.fieldLocation
                              .toLowerCase()
                              .contains(_searchQuery);

                  final matchesStatus =
                      _filterStatus == 'All' ||
                          crop.status == _filterStatus;

                  return matchesSearch && matchesStatus;
                }).toList();

                if (filtered.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.grass,
                          size: 64,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'No crops found',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Tap + to add your first crop',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    return _CropCard(crop: filtered[index]);
                  },
                );
              },
              loading: () =>
                  const Center(child: CircularProgressIndicator()),
              error: (e, _) =>
                  Center(child: Text('Error: $e')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/crops/add'),
        backgroundColor: const Color(0xFF10B981),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Add Crop',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _CropCard extends StatelessWidget {
  final Crop crop;

  const _CropCard({
    required this.crop,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFDCFCE7),
          child: Icon(
            Icons.grass,
            color: Color(0xFF10B981),
          ),
        ),
        title: Text(
          crop.cropType,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(
          '${crop.fieldLocation} • ${crop.quantity} ha',
        ),
        trailing: Chip(
          label: Text(crop.status),
        ),
        onTap: () {
          context.push(
            '/crops/edit?id=${crop.id}',
          );
        },
      ),
    );
  }
}