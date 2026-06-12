import 'package:flutter/material.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {

    const brown = Color(0xFF5C3C2A);

    return Scaffold(

      backgroundColor: const Color(0xFFEDE0D4),

      body: Center(

        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Container(
                height: 120,
                width: 120,

                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons.check,
                  size: 70,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "Payment Successful",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: brown,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Your coffee order has been placed successfully.",
                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: brown,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  onPressed: () {

                    Navigator.popUntil(
                      context,
                          (route) => route.isFirst,
                    );
                  },

                  child: const Text(
                    "Back to Home",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}