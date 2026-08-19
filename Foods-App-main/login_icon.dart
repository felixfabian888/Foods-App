import 'package:flutter/material.dart';

class LoginIcon extends StatelessWidget {
  const LoginIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 180,
        vertical: 40,
      ),
      child: Icon(
        Icons.lock_outline_rounded,
        size: 150,
        color: const Color.fromARGB(255, 136, 133, 133),
      ),
    );
  }
}
