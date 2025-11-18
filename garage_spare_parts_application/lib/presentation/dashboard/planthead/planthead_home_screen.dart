import 'package:flutter/material.dart';
import 'package:garage_spare_parts_application/presentation/profile/screens/profile_screen.dart';
import 'package:garage_spare_parts_application/presentation/employees/chief_supervisor_list_screen.dart';
import 'package:garage_spare_parts_application/presentation/employees/workers_list_screen.dart';
import 'package:garage_spare_parts_application/presentation/inventory/tools/screens/tools_list_screen.dart';
import 'package:garage_spare_parts_application/presentation/requests/requests_home_screen.dart';

class PlantHeadHomeScreen extends StatefulWidget {
 

  const PlantHeadHomeScreen({super.key,});

  @override
  State<PlantHeadHomeScreen> createState() => _PlantHeadHomeScreenState();
}

class _PlantHeadHomeScreenState extends State<PlantHeadHomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
              child: const Icon(
                Icons.account_circle_outlined,
                size: 28,
                color: Color.fromARGB(255, 3, 53, 97),
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            _buildCategoryCard(
              title: "Chief Supervisor",
              icon: Icons.supervisor_account,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ChiefSupervisorListScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            _buildCategoryCard(
              title: "Workers",
              icon: Icons.handyman,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WorkersListScreen()),
                );
              },
            ),
          ],
        ),
      ),

      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildCategoryCard({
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
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    final items = [
      {'icon': Icons.group, 'label': 'Employees'},
      {'icon': Icons.receipt_long, 'label': 'Requests'},
      {'icon': Icons.build, 'label': 'Manage Tools'},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(color: Color.fromARGB(255, 3, 53, 97)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final item = items[index];
          final active = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() => selectedIndex = index);

              if (item['label'] == 'Employees') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        PlantHeadHomeScreen(),
                  ),
                );
              }

              if (item['label'] == 'Requests') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RequestsHomeScreen()),
                );
              }

              if (item['label'] == 'Manage Tools') {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (_) => ToolsScreen(
                //       factoryId: widget.factoryId,
                //     ), 
                //   ),
                // );
              }
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  item['icon'] as IconData,
                  color: active ? Colors.blueAccent : Colors.white,
                  size: 22,
                ),
                const SizedBox(height: 4),
                Text(
                  item['label'] as String,
                  style: TextStyle(
                    color: active ? Colors.blueAccent : Colors.white,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
