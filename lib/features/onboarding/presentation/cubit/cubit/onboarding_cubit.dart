import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:onboarding_screen_2nti/features/onboarding/data/onboarding_local_data_source.dart';
import 'package:onboarding_screen_2nti/features/onboarding/domain/onboarding_entity.dart';

part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final OnboardingLocalDataSource localDataSource;

  OnboardingCubit(this.localDataSource)
    : super(
        OnboardingState(
          pages: localDataSource.getOnboardingPages(),
          currentPage: 0,
        ),
      );

  void changePage(int index) {
    emit(state.copyWith(currentPage: index));
  }
}
