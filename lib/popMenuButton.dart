// ignore_for_file: file_names

import 'package:e_commerce_ui/PopMenuButton/account.dart';
import 'package:e_commerce_ui/PopMenuButton/setting.dart';
import 'package:flutter/material.dart';

class PopMenuButton extends StatelessWidget {
  const PopMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
        title: const Text('Home Page'),
        actions: [
          PopupMenuButton(
              onSelected: (value) {
                if (value == 1) {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SettingView()));
                } else if (value == 2) {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const AccountView()));
                }
              },
              itemBuilder: (context) => const [
                    PopupMenuItem(
                      child: Text('Setting'),
                      value: 1,
                    ),
                    PopupMenuItem(
                      child: Text('Account'),
                      value: 2,
                    ),
                  ]),
        ],
      ),
    );
  }
}
