
import 'package:flutter/material.dart';

class HeadingDetailsSection extends StatelessWidget {
  final String title;

  const HeadingDetailsSection({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
