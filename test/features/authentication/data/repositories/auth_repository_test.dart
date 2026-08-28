import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:muta_app/shared_features/authentication/data/repositories/auth_repository_impl.dart';

class MockAuthDatasource extends Mock {}

void main() {
  late AuthRepositoryImpl repository;

  setUp(() {
    // repository = AuthRepositoryImpl(...);
  });

  test('should return initial auth state', () {
    // Add logic here
  });
}
