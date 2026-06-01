import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../core/utils/logger.dart';
import '../models/sync_operation.dart';

class SyncService {
  final FirebaseFirestore _firestore;
  final Box _syncBox;

  SyncService(this._firestore, this._syncBox);

  Future<void> addToQueue(SyncOperation operation) async {
    await _syncBox.put(operation.id, operation.toJson());
    AppLogger.info('Operation ${operation.id} added to sync queue');
    // Try to sync immediately
    syncNow();
  }

  Future<void> syncNow() async {
    if (_syncBox.isEmpty) return;

    AppLogger.info('Starting sync process...');
    final List<String> keys = _syncBox.keys.cast<String>().toList();
    keys.sort((a, b) {
      final opA = SyncOperation.fromJson(_syncBox.get(a));
      final opB = SyncOperation.fromJson(_syncBox.get(b));
      return opA.timestamp.compareTo(opB.timestamp);
    });

    for (final key in keys) {
      final opData = _syncBox.get(key);
      if (opData == null) continue;

      final operation = SyncOperation.fromJson(opData);
      try {
        await _performRemoteOperation(operation);
        await _syncBox.delete(key);
        AppLogger.info('Synced operation ${operation.id} successfully');
      } catch (e) {
        AppLogger.error('Failed to sync operation ${operation.id}', e);
        // Stop sync on first error to preserve order if needed
        break;
      }
    }
  }

  Future<void> _performRemoteOperation(SyncOperation op) async {
    final docRef = _firestore.collection(op.collection).doc(op.data['id']);

    switch (op.action) {
      case 'CREATE':
      case 'UPDATE':
        await docRef.set(op.data, SetOptions(merge: true));
        break;
      case 'DELETE':
        await docRef.delete();
        break;
    }
  }
}
