// ignore_for_file: file_names

import 'package:flutter/material.dart';

class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account View'),
      ),
      body: const Center(child: Text('Account Page View')),
    );
  }
}
