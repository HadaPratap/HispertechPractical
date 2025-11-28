import 'package:dartz/dartz.dart';

import '../../core/errors/failure.dart';
import '../models/meeting_info.dart';

abstract class VideoRepository {
  Future<Either<Failure, MeetingInfo>> startMeeting(int userId);

  Future<void> startLocalVideo();

  Future<void> stopLocalVideo();

  Future<void> startRemoteVideo();

  Future<void> stopRemoteVideo();

  Future<void> toggleMute();

  Future<void> toggleCamera();

  Future<void> connectRemote(String meetingId);

  Future<void> disconnectRemote();
}


