import 'package:hive/hive.dart';

import '../../../core/constants/hive_boxes.dart';

abstract class AuthLocalDataSource {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> clearToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  Future<Box> _openBox() => Hive.openBox(HiveBoxes.authBox);

  @override
  Future<void> saveToken(String token) async {
    final box = await _openBox();
    await box.put('token', token);
  }

  @override
  Future<String?> getToken() async {
    final box = await _openBox();
    return box.get('token') as String?;
  }

  @override
  Future<void> clearToken() async {
    final box = await _openBox();
    await box.delete('token');
  }
}


