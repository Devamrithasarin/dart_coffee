import 'package:coffee_shop/register.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'login.dart';

class Splash extends StatelessWidget {
  const Splash ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
              color: Colors.orange,
              image: DecorationImage(
                  image:AssetImage('lib/coffeeshopd/coffee_shop2.webp'),
                  fit: BoxFit.fill
              )
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 450,),
                MaterialButton(
                  onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  },
                  height: 55,
                  minWidth: 200,
                  color: Colors.black,
                  textColor: Colors.white,
                  child: Text('Login'),
                ),
                SizedBox(height: 25,),
                MaterialButton(
                  onPressed: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Register()),
                    );
                  },
                  height: 55,
                  minWidth: 200,
                  color: Colors.white,
                  textColor: Colors.black,
                  child: Text('Register'),
                )
              ],
            ),
          ),
        )
    );
  }
}