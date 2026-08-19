import 'package:flutter/material.dart';
import 'package:personal_app/home_page/food_card.dart';

class FoodList extends StatelessWidget {
  const FoodList({super.key});

  @override
  Widget build(BuildContext context) {
    // our food data
    final List<Map<String, String>> foods = [
      {
        'name': 'Burger King',
        'price': 'Rp 50.000',
        'rating': '4.8',
      },
      {
        'name': 'Nasi Goreng',
        'price': 'Rp 25.000',
        'rating': '4.5',
      },
      {
        'name': 'Mie Ayam',
        'price': 'Rp 20.000',
        'rating': '4.3',
      },
      {
        'name': 'Ayam Bakar',
        'price': 'Rp 35.000',
        'rating': '4.7',
      },
      {
        'name': 'Soto Matte',
        'price': 'Rp 60.000',
        'rating': '4.9',
      },
      {
        'name': 'Soto Babi',
        'price': 'Rp 30.000',
        'rating': '5.0',
      },
      {
        'name': 'Kue Bantal (10 pcs)',
        'price': 'Rp 30.000',
        'rating': '4.6',
      },
      {
        'name': 'Gelato',
        'price': 'Rp 40.000',
        'rating': '4.6',
      },
      {
        'name': 'Es Podeng',
        'price': 'Rp 13.000',
        'rating': '4.0',
      },
      {
        'name': 'Soto Nasi',
        'price': 'Rp 10.000',
        'rating': '4.7',
      },
      {
        'name': 'Bubur Jakarta',
        'price': 'Rp 25.000',
        'rating': '4.8',
      },
      {
        'name': 'Kimchi',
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
            'Foods',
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
            children: foods.map((food) {
              return FoodCard(
                foodName: food['name']!,
                price: food['price']!,
                rating: food['rating']!,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
