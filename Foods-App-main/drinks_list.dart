import 'package:flutter/material.dart';
import 'package:personal_app/home_page/drinks_card.dart';

class DrinksList extends StatelessWidget {
  const DrinksList({super.key});

  @override
  Widget build(BuildContext context) {
    // our food data
    final List<Map<String, String>> drinkName = [
      {
        'name': 'Coca Cola',
        'price': 'Rp 10.000',
        'rating': '4.8',
      },
      {
        'name': 'Sprite',
        'price': 'Rp 10.000',
        'rating': '4.5',
      },
      {
        'name': 'Lemon Tea',
        'price': 'Rp 15.000',
        'rating': '4.3',
      },
      {
        'name': 'Sweet Ice Tea',
        'price': 'Rp 5.000',
        'rating': '4.7',
      },
      {
        'name': 'Ice Tea',
        'price': 'Rp 6.000',
        'rating': '4.9',
      },
      {
        'name': 'Hot Tea',
        'price': 'Rp 3.000',
        'rating': '5.0',
      },
      {
        'name': 'Iced Water',
        'price': 'Rp 3.000',
        'rating': '4.6',
      },
      {
        'name': 'Milk',
        'price': 'Rp 4.000',
        'rating': '4.6',
      },
      {
        'name': 'Kopi Susu Aren',
        'price': 'Rp 13.000',
        'rating': '4.0',
      },
      {
        'name': 'Batavia Coffee',
        'price': 'Rp 10.000',
        'rating': '4.7',
      },
      {
        'name': 'Jasmine Tea',
        'price': 'Rp 25.000',
        'rating': '4.8',
      },
      {
        'name': 'Black Tea',
        'price': 'Rp 29.000',
        'rating': '4.6',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // title
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 25),
          child: Text(
            'Drinks',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(height: 15),

        // scrollable food cards
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 25),
          child: Row(
            children: drinkName.map((drinky) {
              return DrinksCard(
                drinks: drinky['name']!,
                price: drinky['price']!,
                rating: drinky['rating']!,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
