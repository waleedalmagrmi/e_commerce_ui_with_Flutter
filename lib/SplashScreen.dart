// ignore_for_file: file_names

import 'package:e_commerce_ui/DrawerView.dart';
import 'package:e_commerce_ui/taponeView.dart';
import 'package:e_commerce_ui/tapviewtow.dart';
import 'package:flutter/material.dart';

//  backgroundColor: Color(0xffF2786D),
// ignore: must_be_immutable
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  GlobalKey<ScaffoldState> scaffoldkey = GlobalKey();
  int selectedPage = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        key: scaffoldkey,
        drawer: const Drawer(child: DrawerView()),
        appBar: AppBar(
          bottom: const TabBar(
              indicatorColor: Colors.yellow,
              unselectedLabelStyle:
                  TextStyle(fontSize: 14, color: Colors.white),
              labelStyle: TextStyle(fontSize: 20, color: Colors.black),
              tabs: [
                // labelColor:lab
                Tab(
                  text: 'tab1',
                  icon: Icon(Icons.car_crash),
                ),
                Tab(
                  text: 'tab2',
                  icon: Icon(Icons.car_rental),
                ),
                Tab(
                  text: 'tab3',
                  icon: Icon(Icons.search),
                ),
              ]),
          title: const Text("ecommerce"),
          leading: IconButton(
              onPressed: () {
                scaffoldkey.currentState!.openDrawer();
              },
              icon: const Icon(Icons.menu)),
          backgroundColor: Colors.pinkAccent,
        ),
        body: TabBarView(
          children: [
            const TapViewOne(),
            const TapViewTow(),
            Container(
              color: Colors.yellow,
            ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
            selectedIndex: selectedPage,
            onDestinationSelected: (value) {
              selectedPage = value;
              setState(() {});
            },
            backgroundColor: Colors.pinkAccent,
            destinations: const [
              NavigationDestination(
                  selectedIcon: Icon(
                    Icons.home,
                    color: Colors.red,
                    size: 35,
                  ),
                  icon: Icon(Icons.home),
                  label: 'Home'),
              NavigationDestination(icon: Icon(Icons.search), label: 'search'),
            ]),
      ),
    );
  }
}


// taponeView.dart