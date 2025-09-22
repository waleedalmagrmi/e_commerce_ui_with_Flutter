// ignore_for_file: file_names

import 'package:flutter/material.dart';

class SearchPageView extends StatelessWidget {
  const SearchPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Page'),
      ),
      body: const Center(child: Text('Search Page View')),
    );
  }
}
