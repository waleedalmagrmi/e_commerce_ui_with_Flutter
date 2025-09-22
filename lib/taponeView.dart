// ignore_for_file: file_names

import 'package:flutter/material.dart';

class TapViewOne extends StatelessWidget {
  const TapViewOne({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 30,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text('Item $index'),
        );
      },
    );
  }
}
