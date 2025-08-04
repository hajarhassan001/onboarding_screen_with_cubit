import 'package:flutter/material.dart';

class RestaurantGridviewPart extends StatelessWidget {
  const RestaurantGridviewPart({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> gridList = [
      {
        "Title": 'Allo Beirut',
        "image": 'assets/images/dd465dd59556573872c0c8e7a278196e9d88d097.jpg',
        'time': "32 mins",
      },
      {
        "Title": 'Laffah',
        "image": 'assets/images/ae1fd5c9299ee0f18f05cde001308726d7e4f263.png',
        'time': "38 mins",
      },
      {
        "Title": 'Falafil Al Rabiah Al kha...',
        "image": 'assets/images/c5626264bc3853f0b6acefb29a716bb837e43526.png',
        'time': "44 mins",
      },
      {
        "Title": 'Barbar',
        "image": 'assets/images/1137a03df38b223dd6ae41f038b38c58175ba383.jpg',
        'time': "34 mins",
      },
      {
        "Title": 'afffff',
        "image": 'assets/images/dd465dd59556573872c0c8e7a278196e9d88d097.jpg',
        'time': "55 mins",
      },
    ];
    return SizedBox(
      height: 200,
      child: GridView.count(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,

        crossAxisCount: 1,
        childAspectRatio: 2, // 👈 نسبة العرض للارتفاع
        mainAxisSpacing: 2, // مسافة بين العناصر
        children:
            gridList.map((item) {
              return Column(
                children: [
                  Container(
                    width: 80,
                    height: 70,

                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xffD9D9D9)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(child: Image.asset(item['image']!)),
                  ),
                  Text(
                    item['Title']!,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  Text(item['time']!, style: TextStyle(fontSize: 10)),
                ],
              );
            }).toList(),
      ),
    );
  }
}
