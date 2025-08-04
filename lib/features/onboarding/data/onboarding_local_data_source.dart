import 'package:onboarding_screen_2nti/features/onboarding/domain/onboarding_entity.dart';

//  OnboardingEntity مجرد كلاس جواه فانكش بترجع ليست من نوع

class OnboardingLocalDataSource {
  List<OnboardingEntity> getOnboardingPages() {
    return const [
      OnboardingEntity(
        image: 'assets/images/onboard1.png',
        title: 'Welcome to Finyx!',
        description:
            'Take control of your finances effortlessly track, save, and grow with ease',
      ),
      OnboardingEntity(
        image: 'assets/images/onboard2.png',
        title: 'Plan your finances',
        description:
            'track your progress, and achieve your financial goals with confidence',
      ),
      OnboardingEntity(
        image: 'assets/images/onboard3.png',
        title: 'Take control of your finances!',
        description:
            'Plan wisely, manage efficiently, and achieve your financial goals with ease.',
      ),
    ];
  }
}
