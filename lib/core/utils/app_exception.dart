import 'package:muta_app/client/api_exceptions.dart';

class ValidationException extends AppException {
  ValidationException({String message = 'Invalid input'}) : super(message);
}
