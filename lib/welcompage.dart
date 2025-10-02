import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myproject_01/myhome.dart';

class WelcomPage extends StatefulWidget {
  const WelcomPage({super.key});

  @override
  State<WelcomPage> createState() => _WelcomPageState();
}

class _WelcomPageState extends State<WelcomPage> {
  @override
  void initState() {
    delayNavigate();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 42),
          child: Text(
            maxLines: 2,
            'Welcome To Word Generator App 👋',
            style: TextStyle(fontSize: 35, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}

delayNavigate() async {
  Future.delayed(const Duration(seconds: 2), () {
    Get.to(() => MyProject());
  });
}
