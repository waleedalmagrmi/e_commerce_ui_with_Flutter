import 'package:flutter/material.dart';

class GenralButton extends StatelessWidget {
  final String name;
  final Function() onPressed;
  const GenralButton({super.key, required this.name, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 40,
      minWidth: double.infinity,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      color: Colors.white,
      onPressed: onPressed,
      child: Text(name),
    );
  }
}
