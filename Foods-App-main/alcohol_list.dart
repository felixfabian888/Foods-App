import 'package:flutter/material.dart';
import 'package:personal_app/home_page/alcohol_card.dart';

class AlcoholList extends StatelessWidget {
  const AlcoholList({super.key});

  @override
  Widget build(BuildContext context) {
    // our food data
    final List<Map<String, String>> alcohol = [
      {
        'name': 'Tuak',
        'price': 'Rp 15.000 / Liter',
        'rating': '4.8',
      },
      {
        'name': 'Arak Bali',
        'price': 'Rp 25.000 / Liter',
        'rating': '4.7',
      },
      {
        'name': 'Brem Bali',
        'price': 'Rp 18.000 / Liter',
        'rating': '4.6',
      },
      {
        'name': 'Sopi Maluku',
        'price': 'Rp 30.000 / Liter',
        'rating': '4.5',
      },
      {
        'name': 'Cap Tikus Minahasa',
        'price': 'Rp 20.000 / Liter',
        'rating': '4.4',
      },
      {
        'name': 'Ciu',
        'price': 'Rp 12.000 / Liter',
        'rating': '4.3',
      },
      {
        'name': 'Moke Flores',
        'price': 'Rp 22.000 / Liter',
        'rating': '4.6',
      },
      {
        'name': 'Saguer',
        'price': 'Rp 16.000 / Liter',
        'rating': '4.5',
      },
      {
        'name': 'Ballo Toraja',
        'price': 'Rp 19.000 / Liter',
        'rating': '4.7',
      },
      {
        'name': 'Papuma',
        'price': 'Rp 28.000 / Liter',
        'rating': '4.4',
      },
      {
        'name': 'Lapen',
        'price': 'Rp 14.000 / Liter',
        'rating': '4.2',
      },
      {
        'name': 'Kameumeut',
        'price': 'Rp 35.000 / Liter',
        'rating': '4.8',
      },
      {
        'name': 'Cendana Wine',
        'price': 'Rp 45.000 / Liter',
        'rating': '4.6',
      },
      {
        'name': 'Baram',
        'price': 'Rp 17.000 / Liter',
        'rating': '4.3',
      },
      {
        'name': 'Palm Wine Sumba',
        'price': 'Rp 21.000 / Liter',
        'rating': '4.5',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // title
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 25),
          child: Text(
            'Alcohol (18+)',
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
            children: alcohol.map((alcohols) {
              return AlcoholCard(
                alcName: alcohols['name']!,
                alcPrice: alcohols['price']!,
                alcRating: alcohols['rating']!,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
