// ignore_for_file: file_names

import 'package:flutter/material.dart';

class CallUsView extends StatelessWidget {
  const CallUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: const Text('Call Us View'),
      ),
      body: const Center(child: Text('Call Us Page View')),
    );
  }
}
