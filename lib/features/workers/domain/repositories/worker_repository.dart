import '../entities/worker.dart';

abstract class WorkerRepository {
  Stream<List<Worker>> getWorkers();
  Future<void> addWorker(Worker worker);
  Future<void> updateWorker(Worker worker);
  Future<void> deleteWorker(String id);
}
