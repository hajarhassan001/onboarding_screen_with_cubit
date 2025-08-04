import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/home_screen.dart';
import 'package:onboarding_screen_2nti/features/onboarding/presentation/cubit/cubit/onboarding_cubit.dart';
import 'package:onboarding_screen_2nti/features/onboarding/presentation/witgets/custom_indicator.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});
  /*
_pageController
 يسمح لنا بالتنقل بين الصفحات بالكود،
  ومتابعة تغيير الصفحة الحالية، والتحكم في الصفحة الابتدائية
  ، بدل الاعتماد فقط على سحب المستخدم.
 */
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        // لو الصفحة إللي واقف فيها المستخدم بتساوي مجموع الليست ناقص واحد يبقا دي أكيد أخر صفحة
        //  محتاجين نعرف علشان نغيير NEXT TO START
        final isLastPage = state.currentPage == state.pages.length - 1;

        return Scaffold(
          body: Column(
            children: [
              Align(
                alignment: Alignment.bottomRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                  child: Text("Skip", style: TextStyle(fontSize: 27)),
                ),
              ),
              const SizedBox(height: 40),

              Expanded(
                child: PageView(
                  controller: _pageController,
                  /*
 
 كل مرة المستخدم يغيّر الصفحة بالسحب، الكود ده:

يعرف رقم الصفحة الجديدة

يبعت الرقم للـ Cubit

والـ Cubit يعمل emit() لحالة جديدة فيها currentPage = index

وده يخلي الـ UI (المؤشر – الزر) يتحدّث تلقائيًا
  */
                  onPageChanged: (index) {
                    context.read<OnboardingCubit>().changePage(index);
                  },
                  children:
                      state.pages.map((page) {
                        return Padding(
                          padding: const EdgeInsets.all(30),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(page.image, height: 250),
                              const SizedBox(height: 40),
                              Text(
                                page.title,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                page.description,
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 16),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                ),
              ),

              CustomIndicator(
                count: state.pages.length,
                currentIndex: state.currentPage,
              ),

              const SizedBox(height: 100),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 20,
                ),
                child: SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (isLastPage) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                        );
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    child: Text(
                      isLastPage ? "Login" : "Next",
                      style: TextStyle(fontSize: 24),
                    ),
                  ),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "New to Finyx ? Register Now",
                  style: TextStyle(fontSize: 16),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}
