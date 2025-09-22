// ignore_for_file: file_names

import 'package:e_commerce_ui/DrawerView/callUs.dart';
import 'package:e_commerce_ui/DrawerView/cart.dart';
import 'package:e_commerce_ui/DrawerView/settings.dart';
import 'package:e_commerce_ui/HomePage.dart';
import 'package:e_commerce_ui/DrawerView/favorites.dart';
import 'package:e_commerce_ui/DrawerView/offers.dart';
import 'package:e_commerce_ui/DrawerView/products.dart';
import 'package:flutter/material.dart';

class DrawerView extends StatelessWidget {
  const DrawerView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      //  padding: EdgeInsets.all(10.0),
      // padding: EdgeInsets.all(15),
      children: [
        _buildMenuItem(
          title: "Home Page",
          icon: Icons.home,
          // onTap: () => print("Home Page"),
          onTap: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => HomePage()));
          },
        ),
        _buildMenuItem(
          title: "Products",
          icon: Icons.shopping_bag,
          onTap: () {
            Navigator.pushNamed(context, 'products');
          },
        ),
        _buildMenuItem(
          title: "Offers",
          icon: Icons.local_offer,
          // onTap: () => print("Offers"),
          onTap: () {
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) => const OffersView()));
          },
        ),
        _buildMenuItem(
          title: "Favorites",
          icon: Icons.favorite,
          onTap: () {
            Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const FavoritesView()),
                (route) => false);
          },
        ),
        _buildMenuItem(
          title: "Cart",
          icon: Icons.shopping_cart,
          //onTap: () => print("Cart"),
          onTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const CartView()));
          },
        ),
        _buildMenuItem(
          title: "Account",
          icon: Icons.person,
          // onTap: () => print("Account"),
          onTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const ProductView()));
          },
        ),
        _buildMenuItem(
          title: "Call Us",
          icon: Icons.call,
          //onTap: () => print("Call Us"),
          onTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const CallUsView()));
          },
        ),
        _buildMenuItem(
          title: "Settings",
          icon: Icons.settings,
          //onTap: () => print("Settings"),
          onTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const SettingsView()));
          },
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required String title,
    required IconData icon,
    required Function onTap,
    // required Function onPressed,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: ListTile(
        leading: Icon(icon, color: Colors.pinkAccent, size: 28),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing:
            const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
        onTap: () => onTap(),
      ),
    );
  }
}
