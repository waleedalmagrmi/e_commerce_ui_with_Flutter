import 'package:e_commerce_ui/DrawerView/favorites.dart';
import 'package:e_commerce_ui/DrawerView/offers.dart';
import 'package:e_commerce_ui/DrawerView/products.dart';
import 'package:e_commerce_ui/Exampl/themInFlutter.dart';
import 'package:e_commerce_ui/HomePage.dart';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

SharedPreferences? sharedPre;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sharedPre = await SharedPreferences.getInstance();
  // print('===============================');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        routes: {
          'home': (context) => const HomePage(),
          'products': (context) => const ProductView(),
          'offers': (context) => const OffersView(),
          'favorites': (context) => const FavoritesView(),
        },
        debugShowCheckedModeBanner: false,
        // theme: ThemeData(
        //     appBarTheme: const AppBarTheme(
        //         titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
        //         iconTheme: IconThemeData(color: Colors.white),
        //         color: Colors.white)),
        // home: LoginView(),
        theme: sharedPre!.getBool('darkMode') == true ? darkMode : lightMode,
        home: const HomePage()
        //home: const OnBoardingView(),
        );
  }
}
