import 'package:e_commerce_ui/main.dart';
import 'package:flutter/material.dart';

class SharedPreferencesDemo extends StatefulWidget {
  const SharedPreferencesDemo({super.key});

  @override
  State<SharedPreferencesDemo> createState() => _SharedPreferencesDemoState();
}

class _SharedPreferencesDemoState extends State<SharedPreferencesDemo> {
  TextEditingController controller = TextEditingController();
  bool darkMode = sharedPre!.getBool('darkMode') == null
      ? false
      : sharedPre!.getBool('darkMode')!;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
        title: const Text('Packages in Flutter (shared_preferences)'),
      ),
      body: Column(
        children: [
          SwitchListTile(
              title: const Text('Dark Mode'),
              value: darkMode,
              onChanged: (val) {
                sharedPre!.setBool('darkMode', val);
                darkMode = val;
                setState(() {});
              }),
        ],
      ),
    );
  }
}
