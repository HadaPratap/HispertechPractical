import 'package:hive/hive.dart';

import '../../../core/constants/hive_boxes.dart';
import '../../models/user_model.dart';

abstract class UserLocalDataSource {
  Future<void> cacheUsers(List<UserModel> users);
  Future<List<UserModel>> getCachedUsers();
}

class UserLocalDataSourceImpl implements UserLocalDataSource {
  Future<Box<List>> _openBox() => Hive.openBox<List>(HiveBoxes.usersBox);

  @override
  Future<void> cacheUsers(List<UserModel> users) async {
    final box = await _openBox();
    await box.put(
      'users',
      users.map((e) => [e.id, e.name, e.avatar]).toList(),
    );
  }

  @override
  Future<List<UserModel>> getCachedUsers() async {
    final box = await _openBox();
    final raw = box.get('users');
    if (raw == null) return [];
    return raw
        .map(
          (e) => UserModel(
            id: e[0] as int,
            name: e[1] as String,
            avatar: e[2] as String,
          ),
        )
        .toList()
        .cast<UserModel>();
  }
}


