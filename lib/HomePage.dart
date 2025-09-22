import 'package:e_commerce_ui/main.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce_ui/DrawerView.dart';
import 'package:e_commerce_ui/SearchPageView.dart';
import 'package:e_commerce_ui/accountView.dart';
import 'package:e_commerce_ui/homeView.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  GlobalKey<ScaffoldState> scaffoldkey = GlobalKey();
  int selectedPage = 0;
  bool isDarkMode = false;

  List<Widget> pages = const [HomeView(), SearchPageView(), AccountView()];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        key: scaffoldkey,
        drawer: const Drawer(child: DrawerView()),
        appBar: AppBar(
          title: Text(
            "ecommerce",
            style: TextStyle(
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
          backgroundColor: Theme.of(context).colorScheme.primary,
          leading: IconButton(
              onPressed: () {
                scaffoldkey.currentState!.openDrawer();
              },
              icon: const Icon(Icons.menu)),
        ),
        body: Stack(
          children: [
            pages[selectedPage],
            Center(
              child: SwitchListTile(
                title: const Text('dark Mode'),
                value: sharedPre!.getBool('darkMode') == true ? true : false,
                onChanged: (value) {
                  sharedPre!.setBool('darkMode', value);
                },
              ),
            ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedPage,
          onDestinationSelected: (value) {
            setState(() {
              selectedPage = value;
            });
          },
          backgroundColor: Theme.of(context).colorScheme.primary,
          destinations: const [
            NavigationDestination(
                selectedIcon: Icon(Icons.home, color: Colors.red, size: 35),
                icon: Icon(Icons.home),
                label: 'Home'),
            NavigationDestination(
                selectedIcon: Icon(Icons.search, color: Colors.red, size: 35),
                icon: Icon(Icons.search),
                label: 'Search'),
            NavigationDestination(
                selectedIcon: Icon(Icons.person, color: Colors.red, size: 35),
                icon: Icon(Icons.person),
                label: 'Users'),
          ],
        ),
      ),
    );
  }
}
