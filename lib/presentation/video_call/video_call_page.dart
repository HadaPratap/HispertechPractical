import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/video/video_call_bloc.dart';
import '../../bloc/video/video_call_event.dart';
import '../../bloc/video/video_call_state.dart';
import '../../core/constants/ui_strings.dart';
import '../../core/services/platform/video_platform_service.dart';
import '../widgets/dialogs.dart';

class VideoCallPage extends StatelessWidget {
  const VideoCallPage({
    super.key,
    required this.userName,
  });

  final String userName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${UiStrings.callWithPrefix}$userName'),
      ),
      body: SafeArea(
        child: BlocConsumer<VideoCallBloc, VideoCallState>(
          listener: (context, state) {
            if (state.errorMessage != null) {
              showErrorDialog(context, state.errorMessage!);
            }
          },
          builder: (context, state) {
            final isInCall = state.isInCall;
            return Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: _VideoSurface(
                          label: UiStrings.localLabel,
                          viewType: VideoPlatformService.localViewType,
                          disabled: !state.isCameraOn,
                        ),
                      ),
                      Expanded(
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            _VideoSurface(
                              label: UiStrings.remoteLabel,
                              viewType: VideoPlatformService.remoteViewType,
                            ),
                            if (state.isScreenSharing)
                              Container(
                                color: Colors.black45,
                                child: Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      Icon(
                                        Icons.screen_share,
                                        color: Colors.white,
                                        size: 40,
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        UiStrings.screenSharingLabel,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (state.meetingInfo != null)
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      '${UiStrings.meetingPrefix}${state.meetingInfo!.meetingId} | ${UiStrings.attendeePrefix}${state.meetingInfo!.attendeeId}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton.filled(
                        onPressed: () =>
                            context.read<VideoCallBloc>().add(MuteToggle()),
                        icon: Icon(
                          state.isMuted ? Icons.mic_off : Icons.mic,
                        ),
                      ),
                      IconButton.filled(
                        onPressed: () =>
                            context.read<VideoCallBloc>().add(CameraToggle()),
                        icon: Icon(
                          state.isCameraOn
                              ? Icons.videocam
                              : Icons.videocam_off,
                        ),
                      ),
                      IconButton.filled(
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          context.read<VideoCallBloc>().add(EndCall());
                          Navigator.of(context).pop();
                        },
                        icon: const Icon(Icons.call_end),
                      ),
                      // Mock share screen button
                      IconButton.filled(
                        onPressed: () => context
                            .read<VideoCallBloc>()
                            .add(ScreenShareToggle()),
                        style: IconButton.styleFrom(
                          backgroundColor: state.isScreenSharing
                              ? Colors.blue
                              : Colors.grey.shade800,
                          foregroundColor: Colors.white,
                        ),
                        icon: Icon(
                          state.isScreenSharing
                              ? Icons.stop_screen_share
                              : Icons.screen_share,
                        ),
                      ),
                    ],
                  ),
                ),
                if (state.isLoading || !isInCall)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      state.isLoading
                          ? UiStrings.connecting
                          : UiStrings.connected,
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _VideoSurface extends StatelessWidget {
  const _VideoSurface({
    required this.label,
    required this.viewType,
    this.disabled = false,
  });

  final String label;
  final String viewType;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    if (!Platform.isAndroid || disabled) {
      return Container(
        color: Colors.black12,
        child: Center(
          child: Text(
            disabled
                ? '$label${UiStrings.videoDisabledSuffix}'
                : '$label${UiStrings.androidOnlyVideo}',
          ),
        ),
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        AndroidView(
          viewType: viewType,
        ),
        Positioned(
          left: 8,
          top: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }
}


