import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/firestore_service.dart';
import '../models/product.dart';

final firestoreServiceProvider = Provider<FirestoreService>((ref) => FirestoreService());

// Stream of all products
final productListProvider = StreamProvider<List<Product>>((ref) {
  return ref.watch(firestoreServiceProvider).streamProducts();
});

// Stream of distinct categories
final productCategoriesProvider = FutureProvider<List<String>>((ref) async {
  return await ref.watch(firestoreServiceProvider).fetchCategories();
});

// Search query state
final productSearchQueryProvider = StateProvider<String>((ref) => '');

// Selected category index (0 = All)
final selectedCategoryIndexProvider = StateProvider<int>((ref) => 0);
