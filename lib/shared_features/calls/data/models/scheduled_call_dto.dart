import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_user_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/scheduled_call_entity.dart';

part 'scheduled_call_dto.freezed.dart';
part 'scheduled_call_dto.g.dart';

@Freezed(toJson: false)
abstract class ScheduledCallDto with _$ScheduledCallDto {
  const ScheduledCallDto._();

  const factory ScheduledCallDto({
    required String callDate,
    required String startTime,
    required String endTime,
    String? description,
    @JsonKey(name: 'call') required ScheduleCallResponseDto callDetails,
  }) = _ScheduledCallDto;

  factory ScheduledCallDto.fromJson(Map<String, dynamic> json) =>
      _$ScheduledCallDtoFromJson(json);

  static List<ScheduledCallDto> fromlist(List calls) {
    return calls
        .map((call) => ScheduledCallDto.fromJson(call as Map<String, dynamic>))
        .toList();
  }

  ScheduledCallEntity toEntity() {
    return ScheduledCallEntity(
      callDate: DateTime.parse(callDate),
      description: description ?? '',
      endTime: endTime,
      startTime: startTime,
      callDetails: callDetails.toCallEntity(),
    );
  }

  static DateTime getScheduledDateTime(String callDate, String startTime) {
    final date = DateTime.parse(callDate);
    final normalized = startTime.toLowerCase().trim();
    final isPm = normalized.endsWith('pm');
    final timePart = normalized.replaceAll('am', '').replaceAll('pm', '');

    final parts = timePart.split(':');
    int hour = int.parse(parts[0]);
    final int minute = int.parse(parts[1]);

    if (isPm && hour != 12) hour += 12;
    if (!isPm && hour == 12) hour = 0;

    return DateTime(date.year, date.month, date.day, hour, minute);
  }

  DateTime get scheduledDateTime => getScheduledDateTime(callDate, startTime);
}

@Freezed(toJson: false)
abstract class ScheduleCallUserResponse with _$ScheduleCallUserResponse {
  const ScheduleCallUserResponse._();

  const factory ScheduleCallUserResponse({
    @JsonKey(name: '_id') required String id,
    dynamic image,
    @JsonKey(defaultValue: '') required String firstName,
    String? lastName,
  }) = _ScheduleCallUserResponse;

  factory ScheduleCallUserResponse.fromJson(Map<String, dynamic> json) {
    return ScheduleCallUserResponse(
      id: json['_id'] ?? json['userId'] ?? '',
      firstName: json['firstName'] as String? ?? '',
      image: json['image'],
      lastName: json['lastName'],
    );
  }

  CallUserEntity toCallUser() {
    String? imageUrl;
    if (image is Map && (image as Map).containsKey('imageUrl')) {
      imageUrl = (image as Map)['imageUrl'];
    } else if (image is String) {
      imageUrl = image;
    }
    return CallUserEntity(
      userId: id,
      userName: '$firstName ${lastName ?? ''}'.trim(),
      imageUrl: imageUrl,
    );
  }
}

@Freezed(toJson: false)
abstract class ScheduleCallResponseDto with _$ScheduleCallResponseDto {
  const ScheduleCallResponseDto._();

  const factory ScheduleCallResponseDto({
    @JsonKey(name: '_id') required String id,
    required dynamic caller,
    required dynamic receiver,
    required String status,
    required String callType,
    required String channelId,
  }) = _ScheduleCallResponseDto;

  factory ScheduleCallResponseDto.fromJson(Map<String, dynamic> json) {
    return ScheduleCallResponseDto(
      id: json['_id'] ?? json['callId'] ?? '',
      caller: json['callerId'] ?? json['caller'],
      receiver: json['receiverId'] ?? json['receiver'],
      status: json['status'] ?? json['callStatus'] ?? '',
      callType: json['callType'] ?? 'audio',
      channelId: json['channelId'] ?? '',
    );
  }

  CallEntity toCallEntity() {
    final callerResp = ScheduleCallUserResponse.fromJson(
      caller as Map<String, dynamic>,
    );
    final receiverResp = ScheduleCallUserResponse.fromJson(
      receiver as Map<String, dynamic>,
    );

    return CallEntity(
      channelId: channelId,
      token: null,
      callId: id,
      callInitiator: switch (AppConfig.userType) {
        UserType.coach => receiverResp.toCallUser(),
        UserType.user => callerResp.toCallUser(),
      },
      agoraUid: null,
      callRecipient: switch (AppConfig.userType) {
        UserType.coach => callerResp.toCallUser(),
        UserType.user => receiverResp.toCallUser(),
      },
      callType: CallType.values.byName(callType),
      callStatus: CallStatus.scheduled,
    );
  }
}
