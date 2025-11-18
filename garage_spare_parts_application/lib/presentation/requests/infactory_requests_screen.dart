import 'package:flutter/material.dart';

class InFactoryRequestsScreen extends StatelessWidget {
  const InFactoryRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          "In-Factory Requests",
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

            /// EXPENSIVE TOOLS REQUEST CARD
            _buildRequestCard(
              title: "Expensive Tools Request",
              icon: Icons.attach_money,
              onTap: () {
                // TODO: Replace with your actual screen
                // Navigator.push(context, MaterialPageRoute(builder: (_) => ExpensiveToolsRequestScreen()));
              },
            ),

            const SizedBox(height: 20),

            /// RESTOCK TOOLS REQUEST CARD
            _buildRequestCard(
              title: "Restock Tools Request",
              icon: Icons.refresh,
              onTap: () {
                // TODO: Replace with your actual screen
                // Navigator.push(context, MaterialPageRoute(builder: (_) => RestockToolsRequestScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }

  // ----------------------------
  // CARD WIDGET
  // ----------------------------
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
