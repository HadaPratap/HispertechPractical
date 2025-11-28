import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class VideoPlatformService {
  static const MethodChannel _channel =
      MethodChannel('com.example.hisper_assesment/video');

  static const String localViewType = 'local-video-view';
  static const String remoteViewType = 'remote-video-view';

  Future<void> startLocalVideo() async {
    if (!kIsWeb) {
      await _channel.invokeMethod('startLocalVideo');
    }
  }

  Future<void> stopLocalVideo() async {
    if (!kIsWeb) {
      await _channel.invokeMethod('stopLocalVideo');
    }
  }

  Future<void> startRemoteVideo() async {
    if (!kIsWeb) {
      await _channel.invokeMethod('startRemoteVideo');
    }
  }

  Future<void> stopRemoteVideo() async {
    if (!kIsWeb) {
      await _channel.invokeMethod('stopRemoteVideo');
    }
  }

  Future<void> toggleMute() async {
    if (!kIsWeb) {
      await _channel.invokeMethod('toggleMute');
    }
  }

  Future<void> toggleCamera() async {
    if (!kIsWeb) {
      await _channel.invokeMethod('toggleCamera');
    }
  }

  Future<void> connectRemoteUser(String meetingId) async {
    if (!kIsWeb) {
      await _channel.invokeMethod(
        'connectRemoteUser',
        {'meetingId': meetingId},
      );
    }
  }

  Future<void> disconnectRemoteUser() async {
    if (!kIsWeb) {
      await _channel.invokeMethod('disconnectRemoteUser');
    }
  }
}


