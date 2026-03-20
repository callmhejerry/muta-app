import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';
import 'package:muta_app/features/calls/domain/entity/scheduled_call_entity.dart';

class ScheduledCallDto {
  final String callDate;
  final String startTime;
  final String endTime;
  final String? description;
  final ScheduleCallResponseDto callResponseDto;

  ScheduledCallDto({
    required this.callDate,
    required this.description,
    required this.endTime,
    required this.startTime,
    required this.callResponseDto,
  });

  factory ScheduledCallDto.fromJson(Map<String, dynamic> json) {
    return ScheduledCallDto(
      callDate: json['callDate'],
      description: json['description'],
      endTime: json['endTime'],
      startTime: json['startTime'],
      callResponseDto: ScheduleCallResponseDto.fromJson(json['call']),
    );
  }

  static List<ScheduledCallDto> fromlist(List calls) {
    return calls.map((call) => ScheduledCallDto.fromJson(call)).toList();
  }

  ScheduledCallEntity toEntity() {
    return ScheduledCallEntity(
      callDate: DateTime.parse(callDate),
      description: description ?? '',
      endTime: endTime,
      startTime: startTime,
      call: callResponseDto.toCallEntity(),
    );
  }

  /// Returns a DateTime combining [callDate] and [startTime] (e.g. "10:00am")
  static DateTime getScheduledDateTime(String callDate, String startTime) {
    // Parse the date
    final date = DateTime.parse(callDate);

    // Normalize: "10:00am" or "10:00AM" → extract parts
    final normalized = startTime.toLowerCase().trim();
    final isPm = normalized.endsWith('pm');
    final timePart = normalized.replaceAll('am', '').replaceAll('pm', '');

    final parts = timePart.split(':');
    int hour = int.parse(parts[0]);
    final int minute = int.parse(parts[1]);

    if (isPm && hour != 12) hour += 12;
    if (!isPm && hour == 12) hour = 0; // midnight edge case

    return DateTime(date.year, date.month, date.day, hour, minute);
  }

  /// Convenience getter using this instance's fields
  DateTime get scheduledDateTime => getScheduledDateTime(callDate, startTime);
}

class ScheduleCallUserResponse {
  final String id;
  final String? image;
  final String firstName;
  final String? lastName;

  ScheduleCallUserResponse({
    required this.firstName,
    required this.id,
    required this.image,
    required this.lastName,
  });

  factory ScheduleCallUserResponse.fromJson(Map<String, dynamic> json) {
    return ScheduleCallUserResponse(
      firstName: json['firstName'],
      id: json['_id'] ?? json['userId'],
      image: json['image']['imageUrl'],
      lastName: json['lastName'],
    );
  }

  CallUserEntity toCallUser() {
    return CallUserEntity(
      userId: id,
      userName: '$firstName ${lastName ?? ''}',
      imageUrl: image,
    );
  }
}

class ScheduleCallResponseDto {
  final String id;
  final ScheduleCallUserResponse caller;
  final ScheduleCallUserResponse receiver;
  final String status;
  final CallType callType;

  final String channelId;

  ScheduleCallResponseDto({
    required this.callType,
    required this.caller,
    required this.id,
    required this.receiver,
    required this.status,
    required this.channelId,
  });

  factory ScheduleCallResponseDto.fromJson(Map<String, dynamic> json) {
    return ScheduleCallResponseDto(
      channelId: json['channelId'],
      callType: CallType.values.byName(json['callType']),
      caller: ScheduleCallUserResponse.fromJson(
        json['callerId'] ?? json['caller'],
      ),
      id: json['_id'] ?? json['callId'],
      receiver: ScheduleCallUserResponse.fromJson(
        json['receiverId'] ?? json['receiver'],
      ),
      status: json['status'] ?? json['callStatus'],
    );
  }

  CallEntity toCallEntity() {
    return CallEntity(
      channelId: channelId,
      token: null,
      callId: id,
      callInitiator: switch (AppConfig.userType) {
        .coach => receiver.toCallUser(),
        .user => caller.toCallUser(),
      },
      agoraUid: null,
      callRecipient: switch (AppConfig.userType) {
        .coach => caller.toCallUser(),
        .user => receiver.toCallUser(),
      },
      callType: callType,
      callStatus: .scheduled,
    );
  }
}
