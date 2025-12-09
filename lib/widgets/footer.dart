import 'package:flutter/material.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.3),
      padding: const EdgeInsets.all(20),
      child: const Center(
        child: Text(
          '© 2025 MOHAMED JISHIL, All rights reserved.',
          style: TextStyle(color: Colors.white54),
        ),
      ),
    );
  }
}
