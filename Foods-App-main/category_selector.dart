import 'package:flutter/material.dart';

class CategorySelector extends StatefulWidget {
  const CategorySelector({super.key});

  @override
  State<CategorySelector> createState() => _CategorySelectorState();
}

class _CategorySelectorState extends State<CategorySelector> {
  String _selected = 'All';

  final List<String> _categories = [
    'All',
    'Food',
    'Drinks',
    'Snacks',
    'Alcohol',
    'Halal Foods',
    'Non-Halal Foods',
    'Nearest',
    'Top Rated',
    'Cheapest',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: AlwaysScrollableScrollPhysics(),
      child: Row(
        children: _categories.map((category) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 3),
            child: FilterChip(
              label: Text(category),
              selected: _selected == category,
              onSelected: (value) {
                setState(() {
                  _selected = category;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
