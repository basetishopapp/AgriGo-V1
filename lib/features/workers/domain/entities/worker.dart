import 'package:freezed_annotation/freezed_annotation.dart';

part 'worker.freezed.dart';

@freezed
class Worker with _$Worker {
  const factory Worker({
    required String id,
    required String fullName,
    required String role, // e.g., Manager, Laborer, Vet
    required String phoneNumber,
    required bool isActive,
    String? imageUrl,
    DateTime? joinedDate,
  }) = _Worker;
}
