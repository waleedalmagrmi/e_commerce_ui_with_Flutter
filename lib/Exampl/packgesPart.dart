import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';

class PackgesPart extends StatelessWidget {
  const PackgesPart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
        title: const Text('Packges in Flutter '),
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text('Test'),
          onPressed: () {
            AwesomeDialog(
              context: context,
              dialogType: DialogType.info,
              animType: AnimType.rightSlide,
              title: 'Dialog Title',
              desc: 'Dialog description here.............',
              btnCancelOnPress: () {},
              btnOkOnPress: () {},
            ).show();
          },
        ),
      ),
    );
  }
}
