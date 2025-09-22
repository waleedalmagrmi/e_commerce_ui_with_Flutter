import 'package:flutter/material.dart';

class TapViewTow extends StatelessWidget {
  const TapViewTow({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 200,
          width: 200,
          color: Colors.red,
        ),
        // Container(
        //   height: 200,
        //   width: 200,
        //   color: Colors.white,
        // ),
        Container(
          height: 200,
          width: 200,
          color: Colors.black,
        ),
      ],
    );
  }
}
