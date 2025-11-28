import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

class UserModel extends Equatable {
  const UserModel({
    required this.id,
    required this.name,
    required this.avatar,
  });

  final int id;

  final String name;

  final String avatar;

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as int,
        name: json['name'] as String,
        avatar: json['avatar'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'avatar': avatar,
      };

  @override
  List<Object?> get props => [id, name, avatar];
}

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 0;

  @override
  UserModel read(BinaryReader reader) {
    final id = reader.readInt();
    final name = reader.readString();
    final avatar = reader.readString();
    return UserModel(id: id, name: name, avatar: avatar);
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer.writeInt(obj.id);
    writer.writeString(obj.name);
    writer.writeString(obj.avatar);
  }
}



