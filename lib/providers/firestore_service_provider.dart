import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/firestore_service.dart';

/// Provides a singleton instance of [FirestoreService] throughout the app.
final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  return FirestoreService();
});
