import 'package:flutter/material.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/Custom_service.dart';

class ServicesPart extends StatelessWidget {
  const ServicesPart({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          CustomService(
            image: "assets/images/13 1.png",
            text: "Up to 50%",
            title: "Food",
          ),
          CustomService(
            image:
                "assets/images/vector-a-set-of-medicine-and-prescription-removebg-preview-2048x1773 1.png",
            text: "20mins",
            title: "Health & wellness",
          ),
          CustomService(
            image: "assets/images/2431e96b9dec2e9d67117924f082ce3c86ad3e5c.png",
            text: "15mins",
            title: "Groceries",
          ),
        ],
      ),
    );
  }
}
