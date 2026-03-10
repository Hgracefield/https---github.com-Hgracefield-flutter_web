import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hyper_link/view/hyper_link2.dart';

class HyperLink extends StatelessWidget {
  const HyperLink({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('현재 페이지'),
          TextButton(
            onPressed: () {
              Get.to(HyperLink2());
            },
            child: Text('다음 페이지'),
          ),
        ],
      ),
    );
  }
}
