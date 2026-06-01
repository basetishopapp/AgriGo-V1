import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/firestore_service_provider.dart';
import '../services/firestore_service.dart';
import '../models/app_user.dart';

/// Streams list of farmer profiles.
final farmerListProvider = StreamProvider<List<AppUser>>((ref) {
  return ref.watch(firestoreServiceProvider).streamFarmers();
});
