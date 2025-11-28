import 'package:equatable/equatable.dart';

abstract class VideoCallEvent extends Equatable {
  const VideoCallEvent();

  @override
  List<Object?> get props => [];
}

class JoinMeeting extends VideoCallEvent {
  const JoinMeeting(this.userId);

  final int userId;

  @override
  List<Object?> get props => [userId];
}

class JoinMeetingWithCode extends VideoCallEvent {
  const JoinMeetingWithCode(this.code);

  final String code;

  @override
  List<Object?> get props => [code];
}

class LocalVideoStarted extends VideoCallEvent {}

class RemoteVideoStarted extends VideoCallEvent {}

class MuteToggle extends VideoCallEvent {}

class CameraToggle extends VideoCallEvent {}

class EndCall extends VideoCallEvent {}

class ScreenShareToggle extends VideoCallEvent {}


