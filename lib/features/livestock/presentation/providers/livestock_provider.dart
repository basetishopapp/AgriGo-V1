import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/animal.dart';
import '../../domain/repositories/livestock_repository.dart';
import '../../data/repositories/livestock_repository_impl.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

final livestockRepositoryProvider = Provider<LivestockRepository?>((ref) {
  final user = ref.watch(authStateProvider).value;
  if (user == null) return null;
  return LivestockRepositoryImpl(FirebaseFirestore.instance, user.uid);
});

final livestockListProvider = StreamProvider<List<Animal>>((ref) {
  final repo = ref.watch(livestockRepositoryProvider);
  if (repo == null) return Stream.value([]);
  return repo.getAnimals();
});

class LivestockNotifier extends StateNotifier<AsyncValue<void>> {
  final LivestockRepository? _repo;

  LivestockNotifier(this._repo) : super(const AsyncValue.data(null));

  Future<void> addAnimal(Animal animal) async {
    if (_repo == null) return;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _repo!.addAnimal(animal));
  }

  Future<void> updateAnimal(Animal animal) async {
    if (_repo == null) return;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _repo!.updateAnimal(animal));
  }

  Future<void> deleteAnimal(String id) async {
    if (_repo == null) return;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _repo!.deleteAnimal(id));
  }
}

final livestockActionProvider = StateNotifierProvider<LivestockNotifier, AsyncValue<void>>((ref) {
  return LivestockNotifier(ref.watch(livestockRepositoryProvider));
});
