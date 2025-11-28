import 'package:equatable/equatable.dart';

class MeetingInfo extends Equatable {
  const MeetingInfo({
    required this.meetingId,
    required this.attendeeId,
  });

  final String meetingId;
  final String attendeeId;

  @override
  List<Object?> get props => [meetingId, attendeeId];
}


