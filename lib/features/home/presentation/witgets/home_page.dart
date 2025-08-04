import 'package:flutter/material.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/appbar_home.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/gotacode_card.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/image_and_indicator_part.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/restaurant_gridview_part.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/services_part.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/shortcuts_part.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(160),
        child: AppbarHome(),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Services:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              ServicesPart(),
              SizedBox(height: 15),

              GotacodeCard(),
              SizedBox(height: 15),

              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Shortcuts:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 15),

              ShortcutsPart(),
              SizedBox(height: 15),

              ImageAndIndicatorPart(),
              SizedBox(height: 15),

              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Popular restaurants nearby:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 20),
              RestaurantGridviewPart(),
            ],
          ),
        ),
      ),
    );
  }
}
