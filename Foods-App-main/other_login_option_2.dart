import 'package:flutter/material.dart';

class LoginOptions2 extends StatefulWidget {
  const LoginOptions2({super.key});

  @override
  State<LoginOptions2> createState() => _LoginOptions2State();
}

class _LoginOptions2State extends State<LoginOptions2> {
  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      style: TextButton.styleFrom(
        fixedSize: Size(300, 25),
        backgroundColor: const Color.fromARGB(255, 139, 139, 139),
      ),
      icon: Icon(
        Icons.phone,
        color: Colors.black,
      ),
      onPressed: () {},
      label: Text(
        'Login With Phone Number',
        style: TextStyle(
          color: Colors.black,
          fontSize: 17,
        ),
      ),
    );
  }
}
