import 'package:json_annotation/json_annotation.dart';
import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/domain/entities/call_entity.dart';
import 'package:muta_app/features/calls/domain/entities/call_history_entity.dart';
import 'package:muta_app/features/calls/domain/entities/call_user_entity.dart';

part 'call_history_dto.g.dart';

@JsonSerializable(createToJson: false)
class CallHistoryDto {
  @JsonKey(name: '_id', defaultValue: '')
  final String id;
  @JsonKey(name: 'callId', defaultValue: '')
  final String callId;
  @JsonKey(name: 'channelId', defaultValue: '')
  final String channelId;
  final String callStatus;
  final CallUserDto caller;
  final CallUserDto receiver;
  final String? createdAt;
  final String? updatedAt;
  final String? startTime;
  final String? endTime;
  final String callType;
  final bool hasRead;

  CallHistoryDto({
    required this.id,
    required this.callId,
    required this.channelId,
    required this.callStatus,
    required this.caller,
    required this.receiver,
    this.createdAt,
    this.updatedAt,
    this.startTime,
    this.endTime,
    required this.callType,
    required this.hasRead,
  });

  factory CallHistoryDto.fromJson(Map<String, dynamic> json) => _$CallHistoryDtoFromJson(json);

  static List<CallHistoryDto> listFromJson(List data) => data.map((e) => CallHistoryDto.fromJson(e as Map<String, dynamic>)).toList();

  CallHistoryEntity toCallHistoryEntity() {
    return CallHistoryEntity(
      hasRead: hasRead,
      callId: callId.isNotEmpty ? callId : id,
      callStatus: CallStatus.values.byName(callStatus),
      caller: caller.toCallUserEntity(),
      channelId: channelId,
      createdAt: createdAt != null ? DateTime.tryParse(createdAt!) : null,
      receiver: receiver.toCallUserEntity(),
      updatedAt: updatedAt != null ? DateTime.tryParse(updatedAt!) : null,
      endTime: endTime != null ? DateTime.tryParse(endTime!) : null,
      startTime: startTime != null ? DateTime.tryParse(startTime!) : null,
      callType: CallType.values.byName(callType),
    );
  }
}

@JsonSerializable(createToJson: false)
class CallUserDto {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(defaultValue: '')
  final String firstName;
  @JsonKey(defaultValue: '')
  final String lastName;
  final String? imageUrl;

  CallUserDto({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.imageUrl,
  });

  factory CallUserDto.fromJson(Map<String, dynamic> json) {
    return CallUserDto(
      id: json['_id'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      imageUrl: json['image'] != null ? json['image']['imageUrl'] as String? : null,
    );
  }

  CallUserEntity toCallUserEntity() {
    return CallUserEntity(
      userId: id,
      userName: "$firstName $lastName",
      imageUrl: imageUrl,
    );
  }
}
