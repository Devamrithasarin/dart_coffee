import 'package:coffee_shop/root_nav.dart';
import 'package:flutter/material.dart';

import 'login.dart';

class Register extends StatelessWidget {
  Register({super.key});

  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController passwordController =
  TextEditingController();

  static const Color brown = Color(0xFF5C3C2A);
  static const Color beige = Color(0xFFEDE0D4);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: beige,

      appBar: AppBar(
        backgroundColor: beige,
        elevation: 0,
        iconTheme: const IconThemeData(
          color: brown,
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              const Text(
                "Create Account ☕",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: brown,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Register to continue",
                style: TextStyle(
                  fontSize: 16,
                  color: brown.withOpacity(0.7),
                ),
              ),

              const SizedBox(height: 40),

              TextField(
                controller: nameController,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,

                  hintText: "Full Name",

                  prefixIcon: const Icon(
                    Icons.person,
                    color: brown,
                  ),

                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(15),

                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: emailController,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,

                  hintText: "Email",

                  prefixIcon: const Icon(
                    Icons.email,
                    color: brown,
                  ),

                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(15),

                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: passwordController,
                obscureText: true,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,

                  hintText: "Password",

                  prefixIcon: const Icon(
                    Icons.lock,
                    color: brown,
                  ),

                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(15),

                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: brown,

                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(15),
                    ),
                  ),

                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  },

                  child: const Text(
                    "REGISTER",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment:
                MainAxisAlignment.center,

                children: [

                  Text(
                    "Already have an account?",
                    style: TextStyle(
                      color: brown.withOpacity(0.7),
                    ),
                  ),

                  const SizedBox(width: 5),

                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: const Text(
                      "Login",
                      style: TextStyle(
                        color: brown,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}