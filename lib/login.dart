import 'package:e_commerce_ui/singin.dart';
import 'package:e_commerce_ui/widget/buttons.dart';
import 'package:e_commerce_ui/widget/coustomTextField.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class LoginView extends StatelessWidget {
  LoginView({super.key});
  TextEditingController controller = TextEditingController();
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
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person,
                  size: 150,
                  color: Colors.white,
                ),
              ),
              const Text(
                'Login ',
                style: TextStyle(fontSize: 50, color: Colors.white),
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
              Container(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: GenralButton(
                    name: 'Login',
                    onPressed: () {},
                  )),
              const SizedBox(
                height: 20,
              ),
              GenralButton(
                name: 'Sign in',
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const Singin()));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// coustomTextField