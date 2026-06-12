import 'dart:async';

import 'package:coffee_shop/coffeeshop.dart';
import 'package:coffee_shop/root_nav.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class coffeeshop extends StatefulWidget {
  const coffeeshop({super.key});

  @override
  State<coffeeshop> createState() => _coffeeshopState();
}

class _coffeeshopState extends State<coffeeshop> {
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 3), (){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Splash()));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          image: DecorationImage(
            image: AssetImage('lib/coffeesplash.jpeg'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 450,),
            Text(
              'Cupful Canvas',
              style: GoogleFonts.greatVibes(
                fontSize: 55,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}