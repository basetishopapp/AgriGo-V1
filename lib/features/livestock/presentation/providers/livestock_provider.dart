import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/service_locator.dart';
import '../../domain/entities/livestock.dart';
import '../../domain/repositories/livestock_repository.dart';
import 'package:agrigo/shared/providers/user_profile_provider.dart';
final livestockStreamProvider = StreamProvider<List<Livestock>>((ref) {
  final userProfile = ref.watch(userProfileProvider).value;
  if (userProfile == null) return const Stream.empty();
  return getIt<LivestockRepository>().watchLivestock(userProfile.uid);
});
