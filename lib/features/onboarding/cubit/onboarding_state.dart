part of 'onboarding_cubit.dart';

class OnboardingState extends Equatable {
  final int currentIndex;

  final bool isLastPage;

  const OnboardingState({this.currentIndex = 0, this.isLastPage = false});

  OnboardingState copyWith({int? currentIndex, bool? isLastPage}) {
    return OnboardingState(
      isLastPage: isLastPage ?? this.isLastPage,
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [currentIndex, isLastPage];
}
