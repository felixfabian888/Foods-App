import 'package:flutter/material.dart';
import 'package:personal_app/login_page/login_icon.dart';
import 'package:personal_app/login_page/password_box.dart';
import 'package:personal_app/login_page/username.dart';
import 'package:personal_app/login_page/login_button.dart';
import 'package:personal_app/login_page/other_login_option_1.dart';
import 'package:personal_app/login_page/other_login_option_2.dart';
import 'package:personal_app/home_page/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  var activeScreen = 'login-page';

  void switchScreen() {
    setState(() {
      activeScreen = 'home-page';
    });
  }

  @override
  Widget build(BuildContext context) {
    if (activeScreen == 'home-page') {
      return HomePage();
    }
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [
              const Color.fromARGB(255, 192, 190, 190),
              const Color.fromARGB(255, 255, 255, 255),
            ],
          ),
        ),
        child: Column(
          children: [
            SizedBox(
              height: 5,
            ),
            LoginIcon(),
            SizedBox(
              height: 55,
            ),
            Row(
              children: [
                SizedBox(
                  width: 30,
                ),
                Text(
                  'welcome back , you\'ve been missed',
                  style: TextStyle(color: Colors.black, fontSize: 14),
                ),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: UsernameBox(),
            ),
            SizedBox(
              height: 15,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: PasswordBox(),
            ),
            SizedBox(
              height: 40,
            ),
            Column(
              children: [
                LoginOptions1(),
                SizedBox(
                  height: 8,
                ),
                LoginOptions2(),
                SizedBox(height: 40),
                LoginButton(onLogin: switchScreen),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
