import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/cubit/home_cubit.dart';
import 'package:onboarding_screen_2nti/features/home/presentation/witgets/custom_indicator_home.dart';

class ImageAndIndicatorPart extends StatelessWidget {
  const ImageAndIndicatorPart({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> images = [
      {"image": "assets/images/2ee0c89126c0ba6d47688d577f95596320274be0.jpg"},
      {"image": "assets/images/_118109970_livreal.png"},
      {"image": "assets/images/2ee0c89126c0ba6d47688d577f95596320274be0.jpg"},
      {"image": "assets/images/_118109970_livreal.png"},
      {"image": "assets/images/2ee0c89126c0ba6d47688d577f95596320274be0.jpg"},
    ];
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return SizedBox(
          height: 220,
          width: 343,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                height: 180,
                width: 343,
                child: PageView(
                  onPageChanged: (index) {
                    context.read<HomeCubit>().changeImagePage(index);
                  },
                  children:
                      images.map((item) {
                        return Image.asset(item["image"]!);
                      }).toList(),
                ),
              ),

              CustomIndicatorHome(
                count: images.length,
                currentIndex: state.currentimage,
              ),
            ],
          ),
        );
      },
    );
  }
}
