import 'package:flutter/material.dart';
import 'package:garage_spare_parts_application/presentation/requests/infactory_requests_screen.dart';

class RequestsHomeScreen extends StatelessWidget {
  const RequestsHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          "Requests",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 3, 53, 97),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
           
            _buildRequestCard(
              title: "Central Office Requests",
              icon: Icons.apartment,
              onTap: () {
                // Navigator.push(context, MaterialPageRoute(builder: (_) => CentralOfficeRequestsScreen()));
              },
            ),

            const SizedBox(height: 20),

            _buildRequestCard(
              title: "In-Factory Requests",
              icon: Icons.factory,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const InFactoryRequestsScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildRequestCard({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 3, 53, 97),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 32),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
          ],
        ),
      ),
    );
  }
}

