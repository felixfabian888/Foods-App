import 'package:flutter/material.dart';
import 'package:personal_app/home_page/home_appbar.dart';
import 'package:personal_app/home_page/category_selector.dart';
import 'package:personal_app/home_page/food_list.dart';
import 'package:personal_app/home_page/drinks_list.dart';
import 'package:personal_app/profile/profile_page.dart';
import 'package:personal_app/near_you_page/nearyou_page.dart';
import 'package:personal_app/home_page/alcohol_list.dart';
import 'package:personal_app/recommended_page/recommended_page.dart';
import 'package:personal_app/discount_page/discount_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // remote control for Scaffold
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // function that opens drawer
  void _openDrawer() {
    _scaffoldKey.currentState!.openDrawer();
  }

  var activeScreen = 'home-page';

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

  void switchScreenProfile() {
    setState(() {
      activeScreen = 'profile-page';
    });
  }

  void switchScreenNearYou() {
    setState(() {
      activeScreen = 'nearyou-page';
    });
  }

  @override
  Widget build(BuildContext context) {
    if (activeScreen == 'profile-page') {
      return ProfilePage();
    }
    if (activeScreen == 'recom-page') {
      return RecomPage();
    }
    if (activeScreen == 'nearyou-page') {
      return NearYouPage();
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
                  child: Text(
                    'Eatify',
                    style: TextStyle(color: Colors.white, fontSize: 30),
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home'),
                onTap: () => Navigator.pop(context),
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
                onTap: switchScreenRecom,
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
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 226, 225, 225),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              HomeAppbar(onMenuPressed: _openDrawer),
              SizedBox(
                height: 25,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.search),
                    label: Text(
                      'What are you looking for ?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: const Color.fromARGB(78, 0, 0, 0),
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 35),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: CategorySelector(),
              ),
              SizedBox(height: 30),

              FoodList(),
              SizedBox(
                height: 15,
              ),
              DrinksList(),
              SizedBox(
                height: 15,
              ),
              AlcoholList(),
              SizedBox(
                height: 15,
              ),
              FoodList(),
            ],
          ),
        ),
      ),
    );
  }
}
