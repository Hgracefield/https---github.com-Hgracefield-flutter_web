import 'package:flutter/material.dart';
import 'package:hyper_link/view/home.dart';
import 'package:hyper_link/view/hyper_link.dart';
import 'package:hyper_link/view/hyper_link2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      // home: const HyperLink(),
      routes: {'/': (context) => HyperLink(), '/next': (context) => HyperLink2()},
      initialRoute: '/',
    );
  }
}
