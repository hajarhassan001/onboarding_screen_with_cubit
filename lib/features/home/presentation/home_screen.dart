import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/cubit/home_cubit.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/appbar_home.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/cart_page.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/categories_page.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/deliver_page.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/home_page.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/profile_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      HomePage(),
      CategoriesPage(),
      DeliverPage(),
      CartPage(),
      ProfilePage(),
    ];

    return BlocProvider(
      create: (context) => HomeCubit(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return Scaffold(
           
            body: pages[state.selectedIndex],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: state.selectedIndex,
              onTap: (index) {
                context.read<HomeCubit>().changeTab(index);
              },
              selectedLabelStyle: TextStyle(color: Colors.black),
              unselectedLabelStyle: TextStyle(color: Colors.black),
              showSelectedLabels: true,
              showUnselectedLabels: true,

              selectedItemColor: Colors.white,
              unselectedItemColor: Color.fromARGB(255, 46, 45, 45),
              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined, color: Colors.black),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Image.asset(
                    "assets/images/material-symbols_action-key-outline.png",
                  ),
                  label: "Categories",
                ),
                BottomNavigationBarItem(
                  icon: Image.asset(
                    "assets/images/icon-park-outline_delivery.png",
                  ),
                  label: "Deliver",
                ),
                BottomNavigationBarItem(
                  icon: Image.asset("assets/images/proicons_cart.png"),
                  label: "Cart",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_2_outlined, color: Colors.black),
                  label: "Profile",
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
