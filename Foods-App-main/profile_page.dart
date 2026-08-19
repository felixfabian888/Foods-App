import 'package:flutter/material.dart';
import 'package:personal_app/home_page/home_appbar.dart';
import 'package:personal_app/home_page/home_page.dart';
import 'package:personal_app/profile/profile_card.dart';
import 'package:personal_app/recommended_page/recommended_page.dart';
import 'package:personal_app/near_you_page/nearyou_page.dart';
import 'package:personal_app/discount_page/discount_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  var activeScreen = 'login-page';

  void switchScreenHome() {
    setState(() {
      activeScreen = 'home-page';
    });
  }

  void switchScreenDiscount() {
    setState(() {
      activeScreen = 'discount-page';
    });
  }

  void switchScreenRecom() {
    setState(() {
      activeScreen = 'recom-page';
    });
  }

  void switchScreenNearYou() {
    setState(() {
      activeScreen = 'nearyou-page';
    });
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // function that opens drawer
  void _openDrawer() {
    _scaffoldKey.currentState!.openDrawer();
  }

  @override
  Widget build(BuildContext context) {
    if (activeScreen == 'home-page') {
      return HomePage();
    }
    if (activeScreen == 'nearyou-page') {
      return NearYouPage();
    }
    if (activeScreen == 'discount-page') {
      return DiscountPage();
    }
    if (activeScreen == 'recom-page') {
      return RecomPage();
    }
    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: Colors.black),
                child: Center(
                  child: Row(
                    children: [
                      SizedBox(
                        width: 25,
                      ),
                      Text(
                        'Eatify',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 50,
                        ),
                      ),
                      SizedBox(
                        width: 40,
                      ),
                      Icon(
                        Icons.no_food_rounded,
                        size: 50,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home'),
                onTap: switchScreenHome,
              ),
              SizedBox(
                height: 15,
              ),
              ListTile(
                leading: Icon(Icons.person),
                title: Text('Profile'),
                onTap: () => Navigator.pop(context),
              ),
              SizedBox(
                height: 15,
              ),
              ListTile(
                leading: Icon(Icons.location_city),
                title: Text('Near You'),
                onTap: switchScreenNearYou,
              ),
              SizedBox(
                height: 15,
              ),
              ListTile(
                leading: Icon(Icons.fastfood),
                title: Text('Recommended'),
                onTap: () {},
              ),
              SizedBox(
                height: 15,
              ),
              ListTile(
                leading: Icon(Icons.discount),
                title: Text('Best Deals'),
                onTap: switchScreenDiscount,
              ),
              SizedBox(
                height: 15,
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('Settings'),
                onTap: () => () {},
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            color: const Color.fromARGB(255, 226, 225, 225),
            child: Column(
              children: [
                SizedBox(height: 10),
                HomeAppbar(onMenuPressed: _openDrawer),
                SizedBox(height: 25),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // your scrollable content goes here
                  SizedBox(height: 25),
                  ProfileCard(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
