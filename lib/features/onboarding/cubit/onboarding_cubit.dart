import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(OnboardingState());
  final PageController pageController = PageController();

  void onPageChange(int index) {
    if (index == 2) {
      emit(state.copyWith(isLastPage: true, currentIndex: index));
    } else {
      emit(state.copyWith(isLastPage: false, currentIndex: index));
    }
  }
}
