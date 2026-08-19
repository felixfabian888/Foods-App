import 'package:flutter/material.dart';

class LoginButton extends StatefulWidget {
  const LoginButton({super.key, required this.onLogin});

  final void Function() onLogin;

  @override
  State<LoginButton> createState() => _LoginButtonState();
}

class _LoginButtonState extends State<LoginButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(0, 255, 255, 255),
        alignment: Alignment.center,
        fixedSize: Size(130, 30),
      ),
      icon: Icon(
        Icons.login,
        color: Colors.black,
      ),
      onPressed: widget.onLogin,
      label: Text(
        'Login',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }
}
