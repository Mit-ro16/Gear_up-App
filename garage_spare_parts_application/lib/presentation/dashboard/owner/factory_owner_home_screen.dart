import 'package:flutter/material.dart';
import 'package:garage_spare_parts_application/data/datasources/local/shared_prefrences/shared_prefrences.dart';
import 'package:garage_spare_parts_application/presentation/factories/screens/factory_lists_screen.dart';
import 'package:garage_spare_parts_application/presentation/inventory/screens/inventory_screen.dart';
import 'package:garage_spare_parts_application/presentation/profile/screens/profile_screen.dart';
import 'package:garage_spare_parts_application/presentation/staff/screens/staff_screen.dart';

class FactoryOwnerHomeScreen extends StatefulWidget {
  const FactoryOwnerHomeScreen({super.key});

  @override
  State<FactoryOwnerHomeScreen> createState() => _FactoryOwnerHomeScreenState();
}

class _FactoryOwnerHomeScreenState extends State<FactoryOwnerHomeScreen> {
  int selectedIndex = 0;
  int? factoryId;

  @override
  void initState() {
    super.initState();
    _loadFactoryId();
  }

  Future<void> _loadFactoryId() async {
    factoryId = await SharedPrefs.getFactoryId();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Factory Dashboard',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 3, 53, 97),
          ),
        ),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Last updated: Just now',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 16),
            _metricsSection(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _metricsSection() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _buildMetricCard('Production Output', '1,240', '+5.1%', Colors.green),
        _buildMetricCard('Frequently Used Tools', '98.2%', '-0.2%', Colors.red),
        _buildMetricCard('Least Used Tools', '5', '+1 Today', Colors.orange),
        _buildMetricCard('Safety Incidents', '0', 'Month to Date', Colors.grey),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, String sub, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 3, 53, 97),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(sub, style: TextStyle(color: color, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    final items = [
      {'icon': Icons.dashboard, 'label': 'Dashboard'},
      {'icon': Icons.precision_manufacturing, 'label': 'Factories'},
      {'icon': Icons.group, 'label': 'Staff'},
      {'icon': Icons.inventory_2, 'label': 'Inventory'},
      {'icon': Icons.local_shipping, 'label': 'Distributors'},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(color: Color.fromARGB(255, 3, 53, 97)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final item = items[index];
          final bool active = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() => selectedIndex = index);

              if (item['label'] == 'Factories') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FactoriesListScreen(),
                  ),
                );
              }

              if (item['label'] == 'Staff') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const StaffScreen()),
                );
              }

              if (item['label'] == 'Inventory') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => InventoryScreen(
                      factoryId: factoryId ?? 0,
                      userRole: "FACTORY_OWNER",
                    ),
                  ),
                );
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
