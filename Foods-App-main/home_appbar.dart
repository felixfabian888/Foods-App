import 'package:flutter/material.dart';

class HomeAppbar extends StatefulWidget {
  const HomeAppbar({super.key, required this.onMenuPressed}); // 👈 added

  final void Function() onMenuPressed; // 👈 receives the function

  @override
  State<HomeAppbar> createState() => _HomeAppbarState();
}

class _HomeAppbarState extends State<HomeAppbar> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        SizedBox(width: 20),

        // 👇 menu icon is now tappable
        GestureDetector(
          onTap: widget.onMenuPressed,
          child: Icon(Icons.menu),
        ),

        Spacer(),
        Icon(
          Icons.food_bank_outlined,
          size: 45,
        ),
        SizedBox(width: 10),
        Text(
          'Eatify',
          style: TextStyle(fontSize: 35, fontStyle: FontStyle.italic),
        ),
        Spacer(),
        IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.face_2,
            size: 45,
          ),
        ),
        SizedBox(width: 10),
      ],
    );
  }
}
