import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const brown = Color(0xFF5C3C2A);
    const beige = Color(0xFFEDE0D4);

    return Scaffold(
      backgroundColor: beige,

      appBar: AppBar(
        title: const Text(
          'About',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: brown,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),

              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [

                Icon(
                  Icons.coffee,
                  size: 60,
                  color: brown,
                ),

                SizedBox(height: 18),

                Text(
                  'CupfulCanvas',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: brown,
                  ),
                ),

                SizedBox(height: 16),

                Text(
                  'CupfulCanvas lets you browse coffee, add items to cart, and place orders for pickup between 9:30 AM and 9:30 PM.\n\n'
                      'You can pay online using Razorpay or UPI, or choose Cash on Pickup.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.6,
                    color: brown,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}