import 'package:flutter/material.dart';

class ShortcutsPart extends StatelessWidget {
  const ShortcutsPart({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Shortcut(
          image: 'assets/images/icon-park-solid_transaction-order.png',
          title: 'Past orders',
        ),
        Shortcut(image: 'assets/images/n.png', title: 'Super Saver'),
        Shortcut(image: 'assets/images/Group 34.png', title: 'Must-tries'),
        Shortcut(image: 'assets/images/Group 9.png', title: 'Give Back'),
        Shortcut(
          image: 'assets/images/ic_baseline-star.png',
          title: 'Best Sellers',
        ),
      ],
    );
  }
}

class Shortcut extends StatelessWidget {
  final String image;
  final String title;

  const Shortcut({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 65,
          width: 65,
          decoration: BoxDecoration(
            color: Color(0xffFFEEE6),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Image.asset(image),
        ),
        Text(
          title,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
