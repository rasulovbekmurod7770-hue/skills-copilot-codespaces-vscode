import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: .infinity,
        height: .infinity,
        decoration: BoxDecoration(color: Color(0xFFFFFFFF)),
        child: Padding(
          padding: const .symmetric(horizontal: 40),
          child: Column(
            children: [
              const SizedBox(height: 67),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Icon(Icons.arrow_back, size: 24),
                  Icon(Icons.more, size: 18),
                ],
              ),
              const SizedBox(height: 24,), 
              Text("My profile" , style: TextStyle(
                        fontSize: 28,
                        fontWeight: .w400,
                        color: Color(0xFF6A515E),
                      ),)
            ],
          ),
        ),
      ),
    );
  }
}
