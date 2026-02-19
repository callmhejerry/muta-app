import 'package:muta_app/features/calls/data/dto/call_response_dto.dart';
import 'package:muta_app/features/calls/domain/entity/scheduled_call_entity.dart';

class ScheduledCallDto {
  final String callDate;
  final String startTime;
  final String endTime;
  final String? description;
  final CallResponseDto callResponseDto;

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
      callResponseDto: CallResponseDto.fromJson(json['call']),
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
