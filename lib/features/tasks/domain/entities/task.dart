import 'package:freezed_annotation/freezed_annotation.dart';

part 'task.freezed.dart';

@freezed
class Task with _$Task {
  const factory Task({
    required String id,
    required String title,
    required String description,
    required DateTime dueDate,
    required String priority, // Low, Medium, High
    required String status, // Pending, In Progress, Completed
    String? assignedWorkerId,
    String? relatedFeatureId, // e.g., a specific Livestock or Crop ID
    required DateTime createdAt,
  }) = _Task;
}
