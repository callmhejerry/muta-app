import 'package:muta_app/features/calls/domain/entity/call_entity.dart';

class ScheduledCallEntity {
  final DateTime callDate;
  final String startTime;
  final String endTime;
  final String description;
  final CallEntity call;

  ScheduledCallEntity({
    required this.callDate,
    required this.description,
    required this.endTime,
    required this.startTime,
    required this.call,
  });
}
