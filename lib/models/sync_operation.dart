import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_operation.freezed.dart';
part 'sync_operation.g.dart';

@freezed
class SyncOperation with _$SyncOperation {
  const factory SyncOperation({
    required String id,
    required String collection,
    required String action, // 'CREATE', 'UPDATE', 'DELETE'
    required Map<String, dynamic> data,
    required DateTime timestamp,
  }) = _SyncOperation;

  factory SyncOperation.fromJson(Map<String, dynamic> json) =>
      _$SyncOperationFromJson(json);
}
