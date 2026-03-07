import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/fitness_level.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/app_exception.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/onboarding/blocs/onboarding_bloc/onboarding_state.dart';
import 'package:muta_app/features/onboarding/presentation/screens/getting_things_ready_screen.dart';
import 'package:muta_app/features/onboarding/presentation/screens/profile_image_screen.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';

class OnboardingBloc extends Cubit<OnboardingBlocState> {
  final UserRepository userRepository;

  OnboardingBloc({required this.userRepository})
    : super(
        OnboardingBlocState(
          age: null,
          fitnessGoal: [],
          fitnessLevel: FitnessLevel.beginner,
          gender: null,
          height: null,
          name: null,
          currentPageIndex: 0,
          weight: null,
          location: null,
          specialty: [],
          yearsOfExperience: null,
        ),
      );

  void validateName(String? name) {
    if (name == null || name.isEmpty) {
      throw ValidationException(message: 'Name cannot be empty');
    }
    if (name.length < 3) {
      throw ValidationException(message: 'Name must be more than 3 characters');
    }
  }

  void validateCoachName(String? name) {
    if (name == null || name.isEmpty) {
      throw ValidationException(message: "Name cannot be empty");
    }
    final names = name.split(RegExp(r'\s+'));

    if (names.length < 2) {
      throw ValidationException(
        message: "Please enter your first name and last name",
      );
    }
    return;
  }

  void validateGender(String? gender) {
    if (gender == null) {
      throw ValidationException(message: 'Gender cannot be empty');
    }

    if (!(gender.trim().toLowerCase() == 'female' ||
        gender.trim().toLowerCase() == 'male')) {
      throw ValidationException(
        message: 'Gender must be either Female or Male',
      );
    }
  }

  void validateAge(int? age) {
    if (age == null) {
      return;
    }
    if (age < 16) {
      throw ValidationException(
        message: 'Please you must be above 16 years old',
      );
    }
  }

  void validateWeight(double? weight) {
    if (weight != null && weight < 1) {
      throw ValidationException(message: 'Weight cannot be zero');
    }
  }

  void validateLocation(String? location) {
    if (location == null || location.isEmpty) {
      throw ValidationException(message: 'Location cannot be empty');
    }
  }

  void validateYearsOfExperience(int? yoe) {
    if (yoe == null) {
      throw ValidationException(message: 'Years of experience cannot be empty');
    }
  }

  void validateHeight(String? value) {
    if (value == null || value.trim().isEmpty) {
      return;
    }

    final trimmedValue = value.trim();

    // Match formats like: 6 or 6'1 or 5'11
    final heightRegex = RegExp(r"^([4-8])(?:'([0-9]|10|11))?$");

    if (!heightRegex.hasMatch(trimmedValue)) {
      throw ValidationException(message: 'Enter a valid height like 6 or 6\'1');
    }

    return; // valid
  }

  void addFitnessGoal({required List<String> fitnessGoals}) {
    if (fitnessGoals.isEmpty) {
      showErrorMessage(
        'Please select fitness goals',
        error: '',
        stackTrace: null,
      );
      return;
    }
    emit(
      state.copyWith(
        fitnessGoal: fitnessGoals,
        currentPageIndex: state.currentPageIndex + 1,
      ),
    );
  }

  void addSpecialty({required List<String> specialty}) {
    if (specialty.isEmpty) {
      showErrorMessage(
        'Please select specialties',
        error: '',
        stackTrace: null,
      );
      return;
    }
    emit(state.copyWith(specialty: specialty));
  }

  void addFitnessLevel({required FitnessLevel fitnessLevel}) {
    emit(state.copyWith(fitnessLevel: fitnessLevel));
  }

  void goForward() {
    emit(state.copyWith(currentPageIndex: state.currentPageIndex + 1));
  }

  void goBack() {
    emit(state.copyWith(currentPageIndex: state.currentPageIndex - 1));
  }

  void addFitnessInfo({
    required String? name,
    required String? gender,
    required int? age,
    double? weight,
    String? height,
  }) {
    try {
      validateAge(age);
      validateGender(gender);
      validateHeight(height);
      validateName(name);
      validateWeight(weight);
      emit(
        state.copyWith(
          name: name,
          age: age,
          gender: gender,
          height: height,
          weight: weight,
        ),
      );
      goForward();
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: 'Validaton Error',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  void addCoachInfo({
    required String? name,
    required String? gender,
    required int? yearsOfExperience,
    required String? location,
  }) {
    try {
      validateGender(gender);
      validateCoachName(name);
      validateLocation(location);
      validateYearsOfExperience(yearsOfExperience);
      emit(
        state.copyWith(
          name: name,
          location: location,
          gender: gender,
          yearsOfExperience: yearsOfExperience,
        ),
      );
      goForward();
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: 'Validaton Error',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  (String firstName, String lastName) getFirstAndLastName() {
    String firstName = '';
    String lastName = '';
    final names = state.name!.trim().split(RegExp(r'\s+'));

    if (names.length > 1) {
      firstName = names[0];
      lastName = names[1];
    } else if (names.length == 1) {
      firstName = names[0];
    }

    return (firstName, lastName);
  }

  Future<void> submit({required BuildContext context}) async {
    try {
      validateGender(state.gender);
      validateName(state.name);

      context.pushNamed(GettingThingsReadyScreen.name);
      await Future.delayed(Duration(milliseconds: 100));

      final (firstName, lastName) = getFirstAndLastName();

      if (AppConfig.userType == UserType.coach) {
        validateLocation(state.location);
        validateYearsOfExperience(state.yearsOfExperience);
        await userRepository.completeCoachOnboarding(
          firstName: firstName,
          lastName: lastName,
          location: state.location!,
          gender: state.gender!,
          yearsOfExperience: state.yearsOfExperience!,
          specialty: state.specialty,
        );
      } else {
        validateAge(state.age);
        validateWeight(state.weight);
        validateHeight(state.height);
        await userRepository.completeOnboarding(
          age: state.age,
          name: firstName,
          lastName: lastName,
          gender: state.gender!,
          fitnessLevel: state.fitnessLevel,
          focusArea: state.fitnessGoal,
          height: state.height,
          weight: state.weight,
        );
      }

      if (context.mounted) {
        context.goNamed(
          ProfileImageScreen.name,
          queryParameters: {"firstName": firstName},
        );
      }
    } catch (e, stackTrace) {
      if (context.mounted && context.canPop()) {
        context.pop();
      }
      if (e is ValidationException) {
        showErrorMessage(
          e.toString(),
          title: 'Validaton Error',
          error: e,
          stackTrace: stackTrace,
        );
      } else {
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      }
    }
  }
}
