import 'package:flutter/material.dart';

class UsernameBox extends StatefulWidget {
  const UsernameBox({super.key});

  @override
  State<UsernameBox> createState() => _UsernameBoxState();
}

class _UsernameBoxState extends State<UsernameBox> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: false, // 👈 hides the text like ••••••
      decoration: InputDecoration(
        labelText: 'Username',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(
            color: Colors.white,
            width: double.infinity,
          ),
        ),
      ),
    );
  }
}
