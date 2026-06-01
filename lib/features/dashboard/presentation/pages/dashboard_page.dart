import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:agrigo/features/auth/presentation/providers/auth_provider.dart';
import 'package:agrigo/providers/farmer_provider.dart';
import 'package:agrigo/providers/product_provider.dart';
import 'package:agrigo/models/product.dart';
import 'package:agrigo/models/app_user.dart';
import 'package:agrigo/widgets/product_card.dart';
import 'package:agrigo/widgets/farmer_card.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).value;
    final productAsync = ref.watch(productListProvider);
    final categoriesAsync = ref.watch(productCategoriesProvider);
    final searchQuery = ref.watch(productSearchQueryProvider);
    final selectedCategoryIdx = ref.watch(selectedCategoryIndexProvider);
    final farmerAsync = ref.watch(farmerListProvider);

    // Build category tabs including 'All'
    final categories = categoriesAsync.when(
      data: (list) => ['All', ...list],
      loading: () => const ['All'],
      error: (_, __) => const ['All'],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('AgriGo Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authRepositoryProvider).signOut(),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Column(
            children: [
              // Search bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search products...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onChanged: (value) => ref.read(productSearchQueryProvider.notifier).state = value,
                ),
              ),
              // Category tabs
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, idx) {
                    final isSelected = idx == selectedCategoryIdx;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: ChoiceChip(
                        label: Text(categories[idx]),
                        selected: isSelected,
                        onSelected: (_) => ref.read(selectedCategoryIndexProvider.notifier).state = idx,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome, ${user?.fullName ?? 'Farmer'}!',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text('What’s happening on your farm today.'),
            const SizedBox(height: 24),
            // Product Grid
            productAsync.when(
              data: (products) {
                // Apply search filter
                var filtered = products;
                final query = searchQuery.toLowerCase();
                if (query.isNotEmpty) {
                  filtered = filtered.where((p) => p.name.toLowerCase().contains(query)).toList();
                }
                // Apply category filter
                final selectedCategory = categories[selectedCategoryIdx];
                if (selectedCategory != 'All') {
                  filtered = filtered.where((p) => p.category == selectedCategory).toList();
                }
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, idx) => ProductCard(product: filtered[idx]),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error loading products: $e')),
            ),
            const SizedBox(height: 32),
            const Text('Featured Farmers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            // Farmer carousel
            farmerAsync.when(
              data: (farmers) => SizedBox(
                height: 180,
                child: PageView.builder(
                  controller: PageController(viewportFraction: 0.8),
                  itemCount: farmers.length,
                  itemBuilder: (context, idx) => FarmerCard(farmer: farmers[idx]),
                ),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error loading farmers: $e')),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green[800],
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.pets), label: 'Animals'),
          BottomNavigationBarItem(icon: Icon(Icons.grass), label: 'Crops'),
          BottomNavigationBarItem(icon: Icon(Icons.task), label: 'Tasks'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
