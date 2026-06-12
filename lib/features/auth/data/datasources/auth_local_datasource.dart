import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/user_model.dart';
import '../../../../core/constants/app_constants.dart';

class AuthLocalDataSource {
  final Box<dynamic> _box = Hive.box<dynamic>(AppConstants.userBox);

  Future<void> cacheUser(UserModel user) async {
    await _box.put('current_user', user.toMap());
  }

  UserModel? getCachedUser() {
    final data = _box.get('current_user') as Map<String, dynamic>?;
    if (data == null) return null;
    return UserModel.fromMap(Map<String, dynamic>.from(data));
  }

  Future<void> clearCachedUser() async {
    await _box.delete('current_user');
  }
}
