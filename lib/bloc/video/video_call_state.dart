import 'package:equatable/equatable.dart';

import '../../data/models/meeting_info.dart';

class VideoCallState extends Equatable {
  const VideoCallState({
    this.isInCall = false,
    this.isMuted = false,
    this.isCameraOn = true,
    this.isScreenSharing = false,
    this.isLoading = false,
    this.meetingInfo,
    this.errorMessage,
  });

  final bool isInCall;
  final bool isMuted;
  final bool isCameraOn;
  final bool isLoading;
  final bool isScreenSharing;
  final MeetingInfo? meetingInfo;
  final String? errorMessage;

  VideoCallState copyWith({
    bool? isInCall,
    bool? isMuted,
    bool? isCameraOn,
    bool? isScreenSharing,
    bool? isLoading,
    MeetingInfo? meetingInfo,
    String? errorMessage,
  }) {
    return VideoCallState(
      isInCall: isInCall ?? this.isInCall,
      isMuted: isMuted ?? this.isMuted,
      isCameraOn: isCameraOn ?? this.isCameraOn,
      isScreenSharing: isScreenSharing ?? this.isScreenSharing,
      isLoading: isLoading ?? this.isLoading,
      meetingInfo: meetingInfo ?? this.meetingInfo,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        isInCall,
        isMuted,
        isCameraOn,
        isScreenSharing,
        isLoading,
        meetingInfo,
        errorMessage,
      ];
}


