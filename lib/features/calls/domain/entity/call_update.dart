import 'package:muta_app/features/calls/domain/entity/call_entity.dart';

class CallUpdate {
  final String callId;
  final CallStatus callStatus;

  CallUpdate({required this.callId, required this.callStatus});
}
