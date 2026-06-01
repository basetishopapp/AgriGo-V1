import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/task.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

@freezed
class TaskModel with _$TaskModel {
  const factory TaskModel({
    required String id,
    required String title,
    required String description,
    required DateTime dueDate,
    required String priority,
    required String status,
    String? assignedWorkerId,
    String? relatedFeatureId,
    required DateTime createdAt,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(json);

  factory TaskModel.fromEntity(Task entity) {
    return TaskModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      dueDate: entity.dueDate,
      priority: entity.priority,
      status: entity.status,
      assignedWorkerId: entity.assignedWorkerId,
      relatedFeatureId: entity.relatedFeatureId,
      createdAt: entity.createdAt,
    );
  }

  Task toEntity() {
    return Task(
      id: id,
      title: title,
      description: description,
      dueDate: dueDate,
      priority: priority,
      status: status,
      assignedWorkerId: assignedWorkerId,
      relatedFeatureId: relatedFeatureId,
      createdAt: createdAt,
    );
  }
}
