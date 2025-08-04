import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding_screen_2nti/features/onboarding/data/onboarding_local_data_source.dart';
import 'package:onboarding_screen_2nti/features/onboarding/presentation/cubit/cubit/onboarding_cubit.dart';
import 'package:onboarding_screen_2nti/features/onboarding/presentation/onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: MaterialApp(
        title: 'Onboarding App',
        debugShowCheckedModeBanner: false,
        home: BlocProvider(
          create: (_) => OnboardingCubit(OnboardingLocalDataSource()),
          child: OnboardingScreen(),
        ),
      ),
    );
  }
}
