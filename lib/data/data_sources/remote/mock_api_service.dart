import 'dart:async';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/mock_data.dart';
import '../../../core/errors/app_exception.dart';
import '../../models/meeting_info.dart';
import '../../models/user_model.dart';

class MockApiService {
  Future<String> login({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(seconds: 1));

    if (email == AppConstants.mockEmail &&
        password == AppConstants.mockPassword) {
      return MockData.mockToken;
    }

    throw AppException('Invalid email or password');
  }

  Future<List<UserModel>> getUsers() async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    return MockData.users;
  }

  Future<MeetingInfo> startMeeting(int userId) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return const MeetingInfo(
      meetingId: AppConstants.staticMeetingId,
      attendeeId: AppConstants.staticAttendeeId,
    );
  }
}


