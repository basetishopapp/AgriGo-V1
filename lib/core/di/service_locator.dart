import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
// Auth
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/signup_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/presentation/controllers/auth_controller.dart';
// Livestock
import '../../features/livestock/data/datasources/livestock_remote_datasource.dart';
import '../../features/livestock/data/datasources/livestock_local_datasource.dart';
import '../../features/livestock/data/repositories/livestock_repository_impl.dart';
import '../../features/livestock/domain/repositories/livestock_repository.dart';
import '../../features/livestock/domain/usecases/get_livestock_usecase.dart';
import '../../features/livestock/domain/usecases/add_livestock_usecase.dart';
import '../../features/livestock/presentation/controllers/livestock_controller.dart';
// Crops
import '../../features/crops/data/datasources/crop_remote_datasource.dart';
import '../../features/crops/data/datasources/crop_local_datasource.dart';
import '../../features/crops/data/repositories/crop_repository_impl.dart';
import '../../features/crops/domain/repositories/crop_repository.dart';
import '../../features/crops/domain/usecases/get_crops_usecase.dart';
import '../../features/crops/presentation/controllers/crop_controller.dart';
import '../../services/sync_service.dart';
import '../constants/app_constants.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../utils/logger.dart';

final getIt = GetIt.instance;

/// Setup all dependencies
Future<void> setupServiceLocator() async {
  try {
    AppLogger.info('Initializing Service Locator...');

    // Firebase Instances
    getIt.registerSingleton<FirebaseAuth>(
      FirebaseAuth.instance,
    );

    getIt.registerSingleton<FirebaseFirestore>(
      FirebaseFirestore.instance,
    );

    getIt.registerSingleton<FirebaseStorage>(
      FirebaseStorage.instance,
    );
    getIt.registerSingleton<GoogleSignIn>(GoogleSignIn.instance);


    // Auth datasources & repository
    getIt.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSource(getIt<FirebaseAuth>(), getIt<FirebaseFirestore>()),
    );

    getIt.registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSource(),
    );

    getIt.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        getIt<FirebaseAuth>(),
        getIt<FirebaseFirestore>(),
        getIt<GoogleSignIn>(),
      ),
    );

    // Auth usecases
    getIt.registerLazySingleton<LoginUseCase>(() => LoginUseCase(getIt<AuthRepository>()));
    getIt.registerLazySingleton<SignupUseCase>(() => SignupUseCase(getIt<AuthRepository>()));
    getIt.registerLazySingleton<LogoutUseCase>(() => LogoutUseCase(getIt<AuthRepository>()));

    // Livestock
    getIt.registerLazySingleton<LivestockRemoteDataSource>(
      () => LivestockRemoteDataSourceImpl(getIt<FirebaseFirestore>()),
    );

    getIt.registerLazySingleton<LivestockLocalDataSource>(
      () => LivestockLocalDataSourceImpl(Hive.box(AppConstants.livestockBox)),
    );

    getIt.registerLazySingleton<LivestockRepository>(
      () => LivestockRepositoryImpl(
        getIt<LivestockRemoteDataSource>(),
        getIt<LivestockLocalDataSource>(),
        getIt<SyncService>(),
      ),
    );

    getIt.registerLazySingleton<GetLivestockUseCase>(
      () => GetLivestockUseCase(getIt<LivestockRepository>()),
    );

    getIt.registerLazySingleton<AddLivestockUseCase>(
      () => AddLivestockUseCase(getIt<LivestockRepository>()),
    );

    // Crops
    getIt.registerLazySingleton<CropRemoteDataSource>(
      () => CropRemoteDataSourceImpl(getIt<FirebaseFirestore>()),
    );

    getIt.registerLazySingleton<CropLocalDataSource>(
      () => CropLocalDataSourceImpl(Hive.box(AppConstants.cropsBox)),
    );

    getIt.registerLazySingleton<CropRepository>(
      () => CropRepositoryImpl(
        getIt<CropRemoteDataSource>(),
        getIt<CropLocalDataSource>(),
        getIt<SyncService>(),
      ),
    );

    getIt.registerLazySingleton<GetCropsUseCase>(
      () => GetCropsUseCase(getIt<CropRepository>()),
    );

    // Sync Service
    getIt.registerLazySingleton<SyncService>(
      () => SyncService(getIt<FirebaseFirestore>(), Hive.box(AppConstants.syncQueueBox)),
    );

    AppLogger.info('Service Locator initialized successfully');
  } catch (e, st) {
    AppLogger.error('Error initializing Service Locator', e, st);
    rethrow;
  }
}

/// Riverpod providers can be defined here or in individual feature modules
final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return getIt<FirebaseAuth>();
});

final firebaseFirestoreProvider = Provider<FirebaseFirestore>((ref) {
  return getIt<FirebaseFirestore>();
});

final firebaseStorageProvider = Provider<FirebaseStorage>((ref) {
  return getIt<FirebaseStorage>();
});

final authControllerProvider = StateNotifierProvider<AuthController, AuthState>((ref) {
  final login = getIt<LoginUseCase>();
  final signup = getIt<SignupUseCase>();
  final logout = getIt<LogoutUseCase>();
  return AuthController(login, signup, logout);
});

final livestockControllerProvider = StateNotifierProvider<LivestockController, AsyncValue<List<Livestock>>>((ref) {
  final getLivestock = getIt<GetLivestockUseCase>();
  final addLivestock = getIt<AddLivestockUseCase>();
  return LivestockController(getLivestock, addLivestock);
});

final cropControllerProvider = StateNotifierProvider<CropController, AsyncValue<List<Crop>>>((ref) {
  final getCrops = getIt<GetCropsUseCase>();
  return CropController(getCrops);
});
