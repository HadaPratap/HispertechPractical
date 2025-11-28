import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/ui_strings.dart';
import '../../core/services/permissions/permission_service.dart';
import '../../data/models/meeting_info.dart';
import '../../data/repositories/video_repository.dart';
import 'video_call_event.dart';
import 'video_call_state.dart';

class VideoCallBloc extends Bloc<VideoCallEvent, VideoCallState> {
  VideoCallBloc({required this.videoRepository})
      : super(const VideoCallState()) {
    on<JoinMeeting>(_onJoinMeeting);
    on<JoinMeetingWithCode>(_onJoinMeetingWithCode);
    on<MuteToggle>(_onMuteToggle);
    on<CameraToggle>(_onCameraToggle);
    on<ScreenShareToggle>(_onScreenShareToggle);
    on<EndCall>(_onEndCall);
  }

  final VideoRepository videoRepository;

  Future<void> _onJoinMeeting(
    JoinMeeting event,
    Emitter<VideoCallState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final granted = await PermissionService.ensureCameraAndMic();
    if (!granted) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: UiStrings.permissionsRequired,
        ),
      );
      return;
    }

    final result = await videoRepository.startMeeting(event.userId);
    await videoRepository.startLocalVideo();
    await videoRepository.startRemoteVideo();
    await result.fold(
      (failure) async {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: failure.message,
            isInCall: false,
          ),
        );
      },
      (meeting) async {
        await videoRepository.connectRemote(meeting.meetingId);
        emit(
          state.copyWith(
            isLoading: false,
            isInCall: true,
            meetingInfo: meeting,
          ),
        );
      },
    );
  }

  Future<void> _onJoinMeetingWithCode(
    JoinMeetingWithCode event,
    Emitter<VideoCallState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final granted = await PermissionService.ensureCameraAndMic();
    if (!granted) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: UiStrings.permissionsRequired,
        ),
      );
      return;
    }

    await videoRepository.startLocalVideo();
    await videoRepository.startRemoteVideo();
    final meeting = MeetingInfo(
      meetingId: event.code,
      attendeeId: AppConstants.staticAttendeeId,
    );
    await videoRepository.connectRemote(meeting.meetingId);
    emit(
      state.copyWith(
        isLoading: false,
        isInCall: true,
        meetingInfo: meeting,
      ),
    );
  }

  Future<void> _onMuteToggle(
    MuteToggle event,
    Emitter<VideoCallState> emit,
  ) async {
    await videoRepository.toggleMute();
    emit(state.copyWith(isMuted: !state.isMuted));
  }

  Future<void> _onCameraToggle(
    CameraToggle event,
    Emitter<VideoCallState> emit,
  ) async {
    final newCameraOn = !state.isCameraOn;
    if (newCameraOn) {
      await videoRepository.startLocalVideo();
    } else {
      await videoRepository.stopLocalVideo();
    }
    await videoRepository.toggleCamera();
    emit(state.copyWith(isCameraOn: newCameraOn));
  }

  Future<void> _onEndCall(
    EndCall event,
    Emitter<VideoCallState> emit,
  ) async {
    await videoRepository.stopLocalVideo();
    await videoRepository.stopRemoteVideo();
    await videoRepository.disconnectRemote();
    emit(
      state.copyWith(
        isInCall: false,
        meetingInfo: null,
      ),
    );
  }

  Future<void> _onScreenShareToggle(
    ScreenShareToggle event,
    Emitter<VideoCallState> emit,
  ) async {
    emit(state.copyWith(isScreenSharing: !state.isScreenSharing));
  }
}


