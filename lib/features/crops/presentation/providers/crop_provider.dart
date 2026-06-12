import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/di/service_locator.dart';
import '../../domain/entities/crop.dart';
import '../../domain/repositories/crop_repository.dart';
import 'package:agrigo/shared/providers/user_profile_provider.dart';

final cropsStreamProvider = StreamProvider<List<Crop>>((ref) {
  final userProfile = ref.watch(userProfileProvider).value;
  if (userProfile == null) return const Stream.empty();
  return getIt<CropRepository>().watchCrops(userProfile.uid);
});
