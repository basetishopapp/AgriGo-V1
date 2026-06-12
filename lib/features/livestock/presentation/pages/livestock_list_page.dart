import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/livestock_provider.dart';
import '../../domain/entities/livestock.dart';

class LivestockListPage extends ConsumerStatefulWidget {
  const LivestockListPage({super.key});

  @override
  ConsumerState<LivestockListPage> createState() => _LivestockListPageState();
}

class _LivestockListPageState extends ConsumerState<LivestockListPage> {
  String _searchQuery = '';
  String _filterType = 'All';

  @override
  Widget build(BuildContext context) {
    final livestockAsync = ref.watch(livestockStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Livestock', style: TextStyle(fontWeight: FontWeight.bold)),
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              onChanged: (val) => setState(() => _searchQuery = val.toLowerCase()),
              decoration: InputDecoration(
                hintText: 'Search animals...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
            ),
          ),

          // Filter chips
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: ['All', 'Cattle', 'Sheep', 'Goat', 'Pig', 'Poultry', 'Other']
                  .map((type) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(type),
                          selected: _filterType == type,
                          selectedColor: const Color(0xFF10B981),
                          labelStyle: TextStyle(
                            color: _filterType == type ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.w500,
                          ),
                          onSelected: (_) => setState(() => _filterType = type),
                        ),
                      ))
                  .toList(),
            ),
          ),
          const SizedBox(height: 8),

          // List
          Expanded(
            child: livestockAsync.when(
              data: (animals) {
                var filtered = animals.where((a) {
                  final matchesSearch = a.animalId.toLowerCase().contains(_searchQuery) ||
                      a.type.toLowerCase().contains(_searchQuery) ||
                      a.breed.toLowerCase().contains(_searchQuery);
                  final matchesFilter = _filterType == 'All' || a.type == _filterType;
                  return matchesSearch && matchesFilter;
                }).toList();

                if (filtered.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.pets_outlined, size: 64, color: Colors.grey.shade300),
                        const SizedBox(height: 16),
                        const Text('No animals found', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                        const SizedBox(height: 8),
                        const Text('Tap + to add your first animal', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final animal = filtered[index];
                    return _AnimalCard(animal: animal);
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/livestock/add'),
        backgroundColor: const Color(0xFF10B981),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Animal', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
      ),
    );
  }
}

class _AnimalCard extends StatelessWidget {
  final Livestock animal;
  const _AnimalCard({required this.animal});

  @override
  Widget build(BuildContext context) {
    final healthColor = animal.healthStatus == 'Healthy'
        ? const Color(0xFF22C55E)
        : animal.healthStatus == 'Sick'
            ? const Color(0xFFEF4444)
            : const Color(0xFFF59E0B);

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => context.push('/livestock/${animal.id}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFFEE2E2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.pets, color: Color(0xFFEF4444)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${animal.type} - ${animal.animalId}',
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${animal.breed} • ${animal.gender} • ${animal.weight}kg',
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: healthColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  animal.healthStatus,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: healthColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
