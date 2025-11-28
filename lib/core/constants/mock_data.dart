import '../../data/models/user_model.dart';

class MockData {
  static const String mockToken = 'MOCK_TOKEN_123';

  static List<UserModel> get users => const [
        UserModel(
          id: 1,
          name: 'Pratap',
          avatar: 'https://i.pravatar.cc/150?img=1',
        ),
        UserModel(
          id: 2,
          name: 'Ravi',
          avatar: 'https://i.pravatar.cc/150?img=2',
        ),
      ];
}


