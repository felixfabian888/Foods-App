import 'package:flutter/material.dart';
import 'package:personal_app/home_page/home_appbar.dart';
import 'package:personal_app/home_page/home_page.dart';
import 'package:personal_app/profile/profile_page.dart';
import 'package:personal_app/near_you_page/nearyou_page.dart';
import 'package:personal_app/home_page/alcohol_list.dart';
import 'package:personal_app/home_page/food_list.dart';
import 'package:personal_app/home_page/drinks_list.dart';
import 'package:personal_app/discount_page/discount_page.dart';

class RecomPage extends StatefulWidget {
  const RecomPage({super.key});

  @override
  State<RecomPage> createState() => _RecomPageState();
}

class _RecomPageState extends State<RecomPage> {
  var activeScreen = 'recom-page';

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

  void switchScreenNearYou() {
    setState(() {
      activeScreen = 'nearyou-page';
    });
  }

  void switchScreenProfile() {
    setState(() {
      activeScreen = 'profile-page';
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
    if (activeScreen == 'profile-page') {
      return ProfilePage();
    }
    if (activeScreen == 'discount-page') {
      return DiscountPage();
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
                onTap: switchScreenProfile,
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
                onTap: () => Navigator.pop(context),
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
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Text(
                      'Foods that best fit you ..',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Divider(),
                  SizedBox(height: 25),
                  FoodList(),
                  SizedBox(height: 10),
                  DrinksList(),
                  SizedBox(
                    height: 15,
                  ),
                  AlcoholList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
