import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_history_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_user_entity.dart';

part 'call_history_dto.freezed.dart';
part 'call_history_dto.g.dart';

@Freezed(toJson: false)
abstract class CallHistoryDto with _$CallHistoryDto {
  const CallHistoryDto._();

  const factory CallHistoryDto({
    @JsonKey(name: '_id', defaultValue: '') required String id,
    @JsonKey(name: 'callId', defaultValue: '') required String callId,
    @JsonKey(name: 'channelId', defaultValue: '') required String channelId,
    @JsonKey(name: "status") required String callStatus,

    @JsonKey(name: "callerId") required CallUserDto caller,
    @JsonKey(name: "receiverId") required CallUserDto receiver,
    String? createdAt,
    String? updatedAt,
    String? startTime,
    String? endTime,
    required String callType,
    required bool isRead,
  }) = _CallHistoryDto;

  factory CallHistoryDto.fromJson(Map<String, dynamic> json) =>
      _$CallHistoryDtoFromJson(json);

  static List<CallHistoryDto> listFromJson(List data) => data
      .map((e) => CallHistoryDto.fromJson(e as Map<String, dynamic>))
      .toList();

  CallHistoryEntity toCallHistoryEntity() {
    return CallHistoryEntity(
      hasRead: isRead,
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

@Freezed(toJson: false)
abstract class CallUserDto with _$CallUserDto {
  const CallUserDto._();

  const factory CallUserDto({
    @JsonKey(name: '_id') required String id,
    @JsonKey(defaultValue: '') required String firstName,
    @JsonKey(defaultValue: '') required String lastName,
    String? imageUrl,
  }) = _CallUserDto;

  factory CallUserDto.fromJson(Map<String, dynamic> json) {
    return CallUserDto(
      id: json['_id'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      imageUrl: json['image'] != null
          ? json['image']['imageUrl'] as String?
          : null,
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
