import 'package:flutter/material.dart';

class ThirdUIPage extends StatelessWidget {
  const ThirdUIPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEED3CC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// Back Button
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),

              const SizedBox(height: 20),

              /// Product Image
              Center(
                child: Image.asset(
                  "assets/headphone.png",
                  height: 200,
                ),
              ),

              const SizedBox(height: 30),

              /// Product Title
              const Text(
                "Apple AirPods",
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              /// Description
              const Text(
                "A mesh textile wraps the ear cushions to provide pillow-like softness.",
                style: TextStyle(color: Colors.black54),
              ),

              const SizedBox(height: 20),

              /// Price
              const Text(
                "\$499.00",
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold),
              ),

              const Spacer(),

              /// Add to Cart Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Add to Cart",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
