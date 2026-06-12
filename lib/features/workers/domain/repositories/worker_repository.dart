import '../entities/worker.dart';

abstract class WorkerRepository {
  Stream<List<Worker>> watchWorkers(String userId);
  Future<void> addWorker(String userId, Worker worker);
  Future<void> updateWorker(String userId, Worker worker);
  Future<void> deleteWorker(String userId, String id);
}
