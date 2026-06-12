import '../entities/task.dart';

abstract class TaskRepository {
  Stream<List<Task>> watchTasks(String userId);
  Future<void> addTask(String userId, Task task);
  Future<void> updateTask(String userId, Task task);
  Future<void> deleteTask(String userId, String id);
}
