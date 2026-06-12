import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';

import '../../domain/entities/worker.dart';
import '../../domain/repositories/worker_repository.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

final _getIt = GetIt.instance;

final workersStreamProvider = StreamProvider<List<Worker>>((ref) {
  final repo = _getIt<WorkerRepository>();
  final user = ref.watch(authUserProvider);

  if (user == null) return const Stream.empty();

  return repo.watchWorkers(user.uid);
});

final workerActionsProvider = Provider<WorkerActions>((ref) {
  return WorkerActions(_getIt<WorkerRepository>(), ref);
});

class WorkerActions {
  final WorkerRepository repo;
  final Ref ref;

  WorkerActions(this.repo, this.ref);

  Future<void> addWorker(Worker worker) async {
    final user = ref.read(authUserProvider);
    if (user == null) return;

    await repo.addWorker(user.uid, worker);
  }

  Future<void> updateWorker(Worker worker) async {
    final user = ref.read(authUserProvider);
    if (user == null) return;

    await repo.updateWorker(user.uid, worker);
  }

  Future<void> deleteWorker(String id) async {
    final user = ref.read(authUserProvider);
    if (user == null) return;

    await repo.deleteWorker(user.uid, id);
  }
}
