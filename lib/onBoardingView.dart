// ignore_for_file: file_names

import 'package:e_commerce_ui/SearchPageView.dart';
import 'package:e_commerce_ui/accountView.dart';
import 'package:e_commerce_ui/homeView.dart';
import 'package:flutter/material.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  PageController onBordingController = PageController();
  int selectedPage = 0;
  List<Widget> pages = const [HomeView(), SearchPageView(), AccountView()];

  List data = ['Waleed', 'Taher', 'Abdo'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          SizedBox(
            height: 300,
            child: PageView.builder(
              controller: onBordingController,
              itemCount: pages.length,
              itemBuilder: ((context, index) {
                return Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.pinkAccent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  //   child: Text(pages[index]),
                  child: Text(data[index]),
                );
              }),
            ),
          ),
          Positioned(
              bottom: 50,
              child: Container(
                  alignment: Alignment.center,
                  width: MediaQuery.sizeOf(context).width,
                  child: ElevatedButton(
                      onPressed: () {
                        onBordingController.nextPage(
                            duration: const Duration(microseconds: 500),
                            curve: Curves.linear);
                      },
                      child: const Text('Next'))))
        ],
      ),
    );
  }
}
