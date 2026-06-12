//import 'package:cupfu/root_nav.dart';
import 'package:coffee_shop/coffeeshop.dart';
import 'package:coffee_shop/root_nav.dart';
import 'package:coffee_shop/splashscreen.dart';
import 'package:flutter/material.dart';

import 'login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const coffeeshop(),
    );
  }
}