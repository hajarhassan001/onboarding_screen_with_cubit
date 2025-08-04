import 'package:flutter/material.dart';

class CustomIndicator extends StatelessWidget {
  final int count;
  final int currentIndex;

  const CustomIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      // الاندكس هنا بيساوي 0 لحد الكاونت ناقص 1
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          height: 10,
          width: isActive ? 24 : 10,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF144a1d) : Colors.grey.shade400,
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }
}
