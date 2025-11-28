import 'package:dartz/dartz.dart';

import '../../core/errors/failure.dart';
import '../../core/services/platform/video_platform_service.dart';
import '../data_sources/remote/mock_api_service.dart';
import '../models/meeting_info.dart';
import 'video_repository.dart';

class VideoRepositoryImpl implements VideoRepository {
  VideoRepositoryImpl({
    required this.api,
    required this.platformService,
  });

  final MockApiService api;
  final VideoPlatformService platformService;

  @override
  Future<Either<Failure, MeetingInfo>> startMeeting(int userId) async {
    try {
      final meeting = await api.startMeeting(userId);
      return Right(meeting);
    } catch (_) {
      return const Left(Failure('Unable to start meeting'));
    }
  }

  @override
  Future<void> startLocalVideo() => platformService.startLocalVideo();

  @override
  Future<void> stopLocalVideo() => platformService.stopLocalVideo();

  @override
  Future<void> startRemoteVideo() => platformService.startRemoteVideo();

  @override
  Future<void> stopRemoteVideo() => platformService.stopRemoteVideo();

  @override
  Future<void> toggleMute() => platformService.toggleMute();

  @override
  Future<void> toggleCamera() => platformService.toggleCamera();

  @override
  Future<void> connectRemote(String meetingId) =>
      platformService.connectRemoteUser(meetingId);

  @override
  Future<void> disconnectRemote() => platformService.disconnectRemoteUser();
}


