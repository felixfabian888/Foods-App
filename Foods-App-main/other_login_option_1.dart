import 'package:flutter/material.dart';

class LoginOptions1 extends StatefulWidget {
  const LoginOptions1({super.key});

  @override
  State<LoginOptions1> createState() => _LoginOptions1State();
}

class _LoginOptions1State extends State<LoginOptions1> {
  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      style: TextButton.styleFrom(
        fixedSize: Size(300, 25),
        backgroundColor: Color.fromARGB(255, 139, 139, 139),
      ),
      icon: Icon(
        Icons.person_pin_circle_outlined,
        color: const Color.fromARGB(255, 0, 0, 0),
      ),
      onPressed: () {},
      label: Text(
        'Login With Google',
        style: TextStyle(
          color: const Color.fromARGB(255, 0, 0, 0),
          fontSize: 17,
        ),
      ),
    );
  }
}
