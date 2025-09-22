// ignore_for_file: file_names

import 'package:flutter/material.dart';

class CoustomTexField extends StatelessWidget {
  final String name;
  final IconData icon;
  final TextEditingController? controller;

  const CoustomTexField(
      {super.key, required this.name, required this.icon, this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
          hintText: name,
          hintStyle: TextStyle(color: Colors.grey.shade100),
          prefixIcon: Icon(
            icon,
            color: Colors.white,
          ),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: Colors.white))),
    );
  }
}

  //  TextField(
  //               decoration: InputDecoration(
  //                   contentPadding: const EdgeInsets.symmetric(vertical: 10),
  //                   hintText: 'Enter your Email',
  //                   hintStyle: TextStyle(color: Colors.grey.shade100),
  //                   prefixIcon: const Icon(
  //                     Icons.email,
  //                     color: Colors.white,
  //                   ),
  //                   enabledBorder: OutlineInputBorder(
  //                       borderRadius: BorderRadius.circular(18),
  //                       borderSide: const BorderSide(color: Colors.white))),
  //             ),
