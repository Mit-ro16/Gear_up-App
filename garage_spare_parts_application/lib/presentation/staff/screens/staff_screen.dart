import 'package:flutter/material.dart';
import 'staff_list_screen.dart';

class StaffScreen extends StatelessWidget {
  const StaffScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {'title': 'Plant Head', 'icon': Icons.manage_accounts},
    {'title': 'Chief', 'icon': Icons.security},
    {'title': 'Workers', 'icon': Icons.handyman},
    {'title': 'Central Officers', 'icon': Icons.apartment},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Staff Categories",
          style: TextStyle(color: Color.fromARGB(255, 3, 53, 97)),
        ),
        backgroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StaffListScreen(category: cat['title']),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 3, 53, 97),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(cat['icon'], color: Colors.white, size: 30),
                  const SizedBox(width: 16),
                  Text(
                    cat['title'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
