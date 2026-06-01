import 'package:hive_flutter/hive_flutter.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/logger.dart';

class HiveConfig {
  static Future<void> initialize() async {
    try {
      AppLogger.info('Initializing Hive...');

      // Initialize Hive
      await Hive.initFlutter();

      // Open all required boxes
      await Hive.openBox<dynamic>(AppConstants.userBox);
      await Hive.openBox<dynamic>(AppConstants.livestockBox);
      await Hive.openBox<dynamic>(AppConstants.cropsBox);
      await Hive.openBox<dynamic>(AppConstants.tasksBox);
      await Hive.openBox<dynamic>(AppConstants.transactionsBox);
      await Hive.openBox<dynamic>(AppConstants.farmHealthBox);
      await Hive.openBox<dynamic>(AppConstants.subscriptionBox);
      await Hive.openBox<dynamic>(AppConstants.syncQueueBox);

      AppLogger.info('Hive initialized successfully');
    } catch (e, st) {
      AppLogger.error('Error initializing Hive', e, st);
      rethrow;
    }
  }

  static Future<void> clearAll() async {
    try {
      await Hive.deleteBoxFromDisk(AppConstants.userBox);
      await Hive.deleteBoxFromDisk(AppConstants.livestockBox);
      await Hive.deleteBoxFromDisk(AppConstants.cropsBox);
      await Hive.deleteBoxFromDisk(AppConstants.tasksBox);
      await Hive.deleteBoxFromDisk(AppConstants.transactionsBox);
      await Hive.deleteBoxFromDisk(AppConstants.farmHealthBox);
      await Hive.deleteBoxFromDisk(AppConstants.subscriptionBox);
      await Hive.deleteBoxFromDisk(AppConstants.syncQueueBox);
      AppLogger.info('All Hive boxes cleared');
    } catch (e, st) {
      AppLogger.error('Error clearing Hive boxes', e, st);
      rethrow;
    }
  }
}
