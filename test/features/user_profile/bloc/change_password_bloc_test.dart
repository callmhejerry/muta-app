import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';

class MockUserRepository extends Mock implements IUserRepository {}

void main() {
  late MockUserRepository userRepository;

  setUp(() {
    userRepository = MockUserRepository();
  });

  // add your tests here
}
