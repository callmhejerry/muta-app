import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/fitness_level.dart';
import 'package:muta_app/core/utils/app_exception.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/features/onboarding/blocs/onboarding_state.dart';
import 'package:muta_app/features/onboarding/screens/getting_things_ready_screen.dart';

class OnboardingBloc extends Cubit<OnboardingBlocState> {
  OnboardingBloc()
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

  void validateGender(String? gender) {
    if (gender == null) {
      throw ValidationException(message: 'Gender cannot be empty');
    }

    if (!(gender.toLowerCase() == 'female' || gender.toLowerCase() == 'male')) {
      throw ValidationException(
        message: 'Gender must be either Female or Male',
      );
    }
  }

  void validateAge(int? age) {
    if (age == null) {
      throw ValidationException(message: 'Age cannot be empty');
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

  void validateHeight(double? height) {
    if (height != null && height < 1) {
      throw ValidationException(message: 'Height cannot be zero');
    }
  }

  void addFitnessGoal({required List<String> fitnessGoals}) {
    if (fitnessGoals.isEmpty) {
      showErrorMessage('Please select fitness goals');
      return;
    }
    emit(
      state.copyWith(
        fitnessGoal: fitnessGoals,
        currentPageIndex: state.currentPageIndex + 1,
      ),
    );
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
    double? height,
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
    } catch (e) {
      showErrorMessage(e.toString(), title: 'Validaton Error');
    }
  }

  Future<void> submit({required BuildContext context}) async {
    try {
      context.pushNamed(GettingThingsReadyScreen.name);

      // TODO : add the actually function to submit user fitness infomation
      await Future.delayed(Duration(seconds: 4));
      if (context.mounted) {
        context.goNamed(HomeScreen.name);
      }
    } catch (e) {
      if (context.mounted) {
        context.pop();
      }
    }
  }
}
