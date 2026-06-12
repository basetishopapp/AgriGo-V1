import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/signup_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/presentation/controllers/auth_controller.dart';

import '../../features/livestock/data/repositories/livestock_repository_impl.dart';
import '../../features/livestock/domain/repositories/livestock_repository.dart';

import '../../features/crops/data/repositories/crop_repository_impl.dart';
import '../../features/crops/domain/repositories/crop_repository.dart';

import '../../features/tasks/data/repositories/task_repository_impl.dart';
import '../../features/tasks/domain/repositories/task_repository.dart';

import '../../features/workers/data/repositories/worker_repository_impl.dart';
import '../../features/workers/domain/repositories/worker_repository.dart';

import '../../features/finance/domain/repositories/finance_repository.dart';
import '../../features/finance/data/repositories/finance_repository_impl.dart';
final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  if (getIt.isRegistered<FirebaseAuth>()) return;

  //--------------------------------------------------
  // Firebase
  //--------------------------------------------------

  getIt.registerLazySingleton<FirebaseAuth>(
    () => FirebaseAuth.instance,
  );

  getIt.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance,
  );

  //--------------------------------------------------
  // Auth Repository
  //--------------------------------------------------

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      getIt<FirebaseAuth>(),
      getIt<FirebaseFirestore>(),
      null,
    ),
  );

  //--------------------------------------------------
  // Livestock Repository
  //--------------------------------------------------

  getIt.registerLazySingleton<LivestockRepository>(
    () => LivestockRepositoryImpl(
      getIt<FirebaseFirestore>(),
    ),
  );

  //--------------------------------------------------
  // Crop Repository
  //--------------------------------------------------

  getIt.registerLazySingleton<CropRepository>(
    () => CropRepositoryImpl(
      getIt<FirebaseFirestore>(),
    ),
  );

  //--------------------------------------------------
  // Task Repository
  //--------------------------------------------------

  getIt.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(
      getIt<FirebaseFirestore>(),
    ),
  );

  //--------------------------------------------------
  // Worker Repository (NEW)
  //--------------------------------------------------

  getIt.registerLazySingleton<WorkerRepository>(
    () => WorkerRepositoryImpl(
      getIt<FirebaseFirestore>(),
    ),
  );
//--------------------------------------------------
// Finance Repository
//--------------------------------------------------

getIt.registerLazySingleton<FinanceRepository>(
  () => FinanceRepositoryImpl(
    getIt<FirebaseFirestore>(),
  ),
);
  //--------------------------------------------------
  // Use Cases
  //--------------------------------------------------

  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<SignupUseCase>(
    () => SignupUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(getIt<AuthRepository>()),
  );

  //--------------------------------------------------
  // Auth Controller
  //--------------------------------------------------

  getIt.registerFactory<AuthController>(
    () => AuthController(
      getIt<LoginUseCase>(),
      getIt<SignupUseCase>(),
      getIt<LogoutUseCase>(),
    ),
  );
}
