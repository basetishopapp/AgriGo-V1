import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/worker.dart';

part 'worker_model.freezed.dart';
part 'worker_model.g.dart';

@freezed
class WorkerModel with _$WorkerModel {
  const factory WorkerModel({
    required String id,
    required String fullName,
    required String role,
    required String phoneNumber,
    required bool isActive,
    String? imageUrl,
    DateTime? joinedDate,
  }) = _WorkerModel;

  factory WorkerModel.fromJson(Map<String, dynamic> json) =>
      _$WorkerModelFromJson(json);

  factory WorkerModel.fromEntity(Worker entity) {
    return WorkerModel(
      id: entity.id,
      fullName: entity.fullName,
      role: entity.role,
      phoneNumber: entity.phoneNumber,
      isActive: entity.isActive,
      imageUrl: entity.imageUrl,
      joinedDate: entity.joinedDate,
    );
  }

  Worker toEntity() {
    return Worker(
      id: id,
      fullName: fullName,
      role: role,
      phoneNumber: phoneNumber,
      isActive: isActive,
      imageUrl: imageUrl,
      joinedDate: joinedDate,
    );
  }
}
