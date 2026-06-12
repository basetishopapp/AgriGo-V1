import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/service_locator.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import 'package:agrigo/shared/providers/user_profile_provider.dart';
final tasksStreamProvider = StreamProvider<List<Task>>((ref) {
  final userProfile = ref.watch(userProfileProvider).value;
  if (userProfile == null) return const Stream.empty();
  return getIt<TaskRepository>().watchTasks(userProfile.uid);
});
