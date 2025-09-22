import 'package:e_commerce_ui/widget/buttons.dart';
import 'package:e_commerce_ui/widget/coustomTextField.dart';
import 'package:flutter/material.dart';

class Singin extends StatelessWidget {
  const Singin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(
          colors: [Colors.blue, Colors.red],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        )),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Create New Accont ',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
              const CoustomTexField(
                name: 'Enter your name',
                icon: Icons.person,
              ),
              const SizedBox(
                height: 20,
              ),
              const CoustomTexField(
                name: 'Enter your Email',
                icon: Icons.email,
              ),
              const SizedBox(
                height: 20,
              ),
              const CoustomTexField(
                  name: 'Enter your Pasword', icon: Icons.password),
              const SizedBox(
                height: 20,
              ),
              GenralButton(name: 'create Accont', onPressed: () {})
            ],
          ),
        ),
      ),
    );
  }
}
