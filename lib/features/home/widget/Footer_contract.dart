import 'package:flutter/material.dart';

class FooterContract extends StatelessWidget {
  const FooterContract({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: Colors.black,
      child: const Text(
        '© 2024 ClassyShop. All rights reserved.',
        style: TextStyle(color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }
}
